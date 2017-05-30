From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenVPN: custom start command
Date: Tue, 30 May 2017 18:50:14 +0000
Message-ID: <26255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26255
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to start an OpenVPN  client in a namespace (by preprending "ip netns exec vpn ") as well as pass username and password ("--auth-user-pass"). There is no option for either, so I wonder how to get there.

I tried `systemd.services.openvpn-(name).serviceConfig.ExecStart = lib.mkForce "echo 0";` which resulted in 

> openvpn-{name}.service: Service lacks both ExecStart= and ExecStop= setting. Refusing.

But even if that was working, I probably couldn't pass the config file .. so maybe a change to the service is needed for these use cases?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26255
