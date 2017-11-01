From: "Tehnix" <Tehnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arcanist fails to build on macOS because of failing dependency php-7.1.9
Date: Wed, 01 Nov 2017 01:54:52 +0000
Message-ID: <31059.c340956115@nixpkgs.nixlore.dev>
In-Reply-To: <31059@nixpkgs.nixlore.dev>
References: <31059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31059#issuecomment-340956115
X-GitHub-Login: Tehnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the [advice from here](https://www.reddit.com/r/haskell/comments/79xhj5/anyone_able_to_nixshell_p_arcanist_on_macos_high/dp65092/), it seems that adding an overlay to `~/.config/nixpkgs/overlays/default.nix` solves the issue,

```
self: super:

{
  php = super.stdenv.lib.overrideDerivation super.php (oldAttrs: {
    CXXFLAGS = "-std=c++11";
  });
}
```

I can confirm this made the package work.

Being quite new to nix, I don't know if this is something that should be fixed in the package itself?
