From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel tries to recompile when building system from nix-shell
Date: Sat, 08 Dec 2018 11:22:40 +0000
Message-ID: <51681.c445451972@nixpkgs.nixlore.dev>
In-Reply-To: <51681@nixpkgs.nixlore.dev>
References: <51681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51681#issuecomment-445451972
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short-term answer is probably to revert. That said, it is very neat to have complete development shells like this. Maybe:

```
{
  linuxShellFor = drv: drv.overrideAttrs (super: {
    nativeBuildInputs = super.nativeBuildInputs ++ [ ncurses pkgconfig ];
  });
}
```
