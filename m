From: "ArnoVanneste" <ArnoVanneste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/rabbitmq: rabbitmq.service is ordered only after epmd.socket, so a stop can fail with nodistribution
Date: Sat, 19 Dec 2026 20:12:59 +0000
Message-ID: <604786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604786
X-GitHub-Login: ArnoVanneste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/modules/services/amqp/rabbitmq.nix sets

after = [ "network.target" "epmd.socket" ];
wants = [ "network.target" "epmd.socket" ];
and ExecStop = "${cfg.package}/sbin/rabbitmqctl shutdown".

rabbitmqctl needs a running epmd. Because the unit is ordered only after epmd.socket and not after epmd.service, systemd does not order the two services against each other when both are stopped in the same transaction. On a nixos-rebuild switch that restarts both, epmd can exit first; rabbitmqctl shutdown then fails with nodistribution (exit status 78), rabbitmq.service is marked failed, and the broker is only stopped by the following SIGTERM.

Steps to reproduce
Enable services.rabbitmq (here pulled in by services.onlyoffice).
Make a change that restarts both epmd.service and rabbitmq.service on the next switch (e.g. an Erlang update).
nixos-rebuild switch.
Expected behaviour
rabbitmq stops cleanly before epmd goes away.

Actual behaviour
rabbitmq.service fails on stop: rabbitmqctl shutdown exits 78 (nodistribution).

Workaround
systemd.services.rabbitmq.after = [ "epmd.service" ];
Stops run in reverse order of After=, so rabbitmq's ExecStop runs while epmd is still up. Adding epmd.service to the module's after would fix it upstream.

Metadata
NixOS 26.11 (nixpkgs d33083e); still the same on master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604786
