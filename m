From: "jhenahan" <jhenahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stylish-haskell-0.9.1.1 fails (tests)
Date: Wed, 02 May 2018 19:07:23 +0000
Message-ID: <39874.c386087141@nixpkgs.nixlore.dev>
In-Reply-To: <39874@nixpkgs.nixlore.dev>
References: <39874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39874#issuecomment-386087141
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the moment, you can use `(dontCheck stylish-haskell)`, but this is already fixed upstream.

https://github.com/jaspervdj/stylish-haskell/issues/206

You can also override the current derivation (until the one in `nixpkgs` is updated) with something like

    stylish-haskell = (overrideSrc super.stylish-haskell {
      version = "0.9.2.0";
      src = pkgs.fetchFromGitHub {
        owner = "jaspervdj";
        repo = "stylish-haskell";
        rev = "7fac380bd83d51191e223560449d808e323d7ca6";
        sha256 = "18rvyhx1qdigjnwbh7x1m6q0l7nyfd0bnpwkagqbd8kzaf0nr3wr";
        #date = 2018-05-01T20:29:37+02:00;
      };
    });
