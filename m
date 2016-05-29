From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] NAT module: allow hot rules replace after `nixos-rebuild switch`
Date: Sun, 29 May 2016 21:02:43 +0000
Message-ID: <15815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15815
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was playing with NAT module and suddenly realized, that nothing changes whatever options I set. Port forwarding didn't work. I checked `iptables -t nat -L` --- it was empty for this configuration:

```
   networking.nat.enable = true;
   networking.nat.forwardPorts = [
     { destination = "127.0.0.1:22"; sourcePort = 1022; }
   ];
```

After a bit of struggle and couple of lost hours I added locally this line:

```
systemd.services.nat.wantedBy = [ "default.target" ];
```

Now I can change nat rules in configuration.nix and they are correctly applied after `switch`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15815
base-commit: fd9cabe3a308d5cca2fb6c38a3192057ce1e444a
