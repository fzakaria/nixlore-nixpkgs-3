From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] racket-minimal: init at 6.12.0 (same as racket)
Date: Sat, 10 Feb 2018 11:40:08 +0000
Message-ID: <34801.rc167396640@nixpkgs.nixlore.dev>
In-Reply-To: <34801.patch.a4763e1fd20c@nixpkgs.nixlore.dev>
References: <34801@nixpkgs.nixlore.dev> <34801.patch.a4763e1fd20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34801#discussion_r167396640
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
> @@ -0,0 +1,17 @@
> [...]
> +racket.overrideAttrs (oldAttrs: rec {
> +  name = "racket-minimal-${oldAttrs.version}";
> +  src = oldAttrs.src.override {
> +    inherit name;
> +    sha256 = "0c565jy2y3gjl5lncd5adjsrj8c24p4i062kphv26ni5q1nn5ip5";
> +  };
> +
> +  description = "Racket without bundled packages, such as Mr Racket.";

Dr.Racket?
