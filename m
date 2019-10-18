From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cadvisor: don't enable docker
Date: Fri, 18 Oct 2019 10:55:01 +0000
Message-ID: <71329.c543671996@nixpkgs.nixlore.dev>
In-Reply-To: <71329@nixpkgs.nixlore.dev>
References: <71329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71329#issuecomment-543671996
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service still depends on docker.service, so it should still work when docker is explicitly enabled (though I haven't tested this).

Depending on a missing service doesn't seem to cause problems.
Alternatively we could check `virtualisation.docker.enable` and `services.influxdb.enable` while deciding the value of `systemd.services.cadvisor.after`.
