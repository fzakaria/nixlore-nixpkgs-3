From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some icons (SVG?) are not displayed in Xfce in 16.09beta172
Date: Mon, 23 Oct 2017 11:22:28 +0000
Message-ID: <18536.c338628082@nixpkgs.nixlore.dev>
In-Reply-To: <18536@nixpkgs.nixlore.dev>
References: <18536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18536#issuecomment-338628082
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the following configuration snippet fixes the issue?
```nix
{
  environment.pathsToLink = [ "/lib/gdk-pixbuf-2.0" ];
}
```

If it does, could you open a PR to add it to the following variable? https://github.com/NixOS/nixpkgs/blob/710973e354cc0f1c18a2d201f631d54420c6084a/nixos/modules/services/x11/desktop-managers/xfce.nix#L123-L124

EDIT: if it does not, try adding `GDK_PIXBUF_MODULE_FILE` like this:  https://github.com/NixOS/nixpkgs/blob/710973e354cc0f1c18a2d201f631d54420c6084a/nixos/modules/services/x11/desktop-managers/xfce.nix#L126
