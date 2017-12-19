From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool does not work in XFCE
Date: Tue, 19 Dec 2017 10:15:48 +0000
Message-ID: <5298.c352699537@nixpkgs.nixlore.dev>
In-Reply-To: <5298@nixpkgs.nixlore.dev>
References: <5298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5298#issuecomment-352699537
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -E "with import <nixpkgs> {}; gnome3.gnome-tweak-tool.overrideAttrs (super: { buildInputs = super.buildInputs ++ [ gnome3.mutter ]; })"
```
At least opens.
