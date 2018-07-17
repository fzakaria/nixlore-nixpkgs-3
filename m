From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Tue, 17 Jul 2018 04:54:08 +0000
Message-ID: <31826.c405459101@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-405459101
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this, but after some quick hacking I was surprised to notice that the emacs doesn't actually do exactly what I was expecting:

```nix
  config = mkIf (cfg.enable || cfg.install) {. 
    systemd.user.services.emacs = {
      ....
    } // optionalAttrs cfg.enable { wantedBy = [ "default.target" ]; };
```

Specifically it uses `systemd.user.services` for both scenarios. This doesn't sound right for syncthing: I want to be able to deploy it to the cloud for "non-interactive" use. I may need to retract my initial reaction.
