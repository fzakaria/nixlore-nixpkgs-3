From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Browse Network Shares in Thunar
Date: Sat, 12 Aug 2017 13:42:12 +0000
Message-ID: <22064.c321981827@nixpkgs.nixlore.dev>
In-Reply-To: <22064@nixpkgs.nixlore.dev>
References: <22064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22064#issuecomment-321981827
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is apparently intentionally because "samba is a rather heavy dependency", see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/xfce/default.nix#L18) in the code.

Workaround using packageOverrides which fixes the problem for me:
```
nixpkgs.config.packageOverrides = pkgs: {
  xfce = pkgs.xfce // {
    gvfs = pkgs.gvfs;
  };
};
```
