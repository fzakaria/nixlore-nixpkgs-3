From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Mon, 19 Nov 2018 11:48:19 +0000
Message-ID: <50455.c439866951@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-439866951
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp What display manager are you using?

I use slim as display manager. My config is

```nix
{ config, pkgs, ... }:{
  services.xserver.displayManager.slim = {
    enable = true;
    defaultUser = "justin";
  };
}
```

#46912 reports the same issue with sddm and is probably related.

AFAICT `XDG_RUNTIME_DIR` should be set all the time, e.g. if you log into a virtual terminal via Ctrl+Alt+F1, the variable is set. So imo the bug is, that it is not set.
