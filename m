From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Sat, 01 Oct 2016 05:00:20 +0000
Message-ID: <19117.rc81444039@nixpkgs.nixlore.dev>
In-Reply-To: <19117.rc81443571@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev> <19117.rc81443571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117#discussion_r81444039
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +    src = fetchgit {
> +      url = "https://github.com/antirez/linenoise.git";
> +      rev = "c894b9e59f02203dbe4e2be657572cf88c4230c3";
> +      sha256 = "0wasql7ph5g473zxhc2z47z3pjp42q0dsn4gpijwzbxawid71b4w";
> +    };
> +
> +    phases = ["unpackPhase" "buildPhase" "installPhase"];

Oh, I didn't know about the noop.
So you prefer that I explicitly says that each phases are noop rather than saying that only those phases are used?
