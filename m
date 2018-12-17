From: "andywhite37" <andywhite37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains editors SIGABRTing on master
Date: Mon, 17 Dec 2018 17:22:48 +0000
Message-ID: <52302.c447926768@nixpkgs.nixlore.dev>
In-Reply-To: <52302@nixpkgs.nixlore.dev>
References: <52302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52302#issuecomment-447926768
X-GitHub-Login: andywhite37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this with idea-ultimate too.  I'm not able to look into it further at the moment, but I'm using this package override against the *stable* package as a workaround for now.  For other editors, you can find the appropriate download URI and sha256.

```
  nixpkgs.config.packageOverrides = pkgs: rec {
    idea.idea-ultimate = pkgs.lib.overrideDerivation pkgs.idea.idea-ultimate (attrs: {
      src = pkgs.fetchurl {
        url = "https://download.jetbrains.com/idea/ideaIU-2018.3.1-no-jdk.tar.gz";
        sha256 = "2812f396a096e462a9552f0186a7516ab5d4a3eaa6ebcef36af89db12bbd0d74";
      };
    });
  };
```
