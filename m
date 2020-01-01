From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added micronucleus
Date: Wed, 01 Jan 2020 17:56:01 +0000
Message-ID: <76621.rc362335417@nixpkgs.nixlore.dev>
In-Reply-To: <76621.patch.8e5b810ac85f@nixpkgs.nixlore.dev>
References: <76621@nixpkgs.nixlore.dev> <76621.patch.8e5b810ac85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76621#discussion_r362335417
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/micronucleus/default.nix b/pkgs/development/tools/misc/micronucleus/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +   pname = "micronucleus";
> +   version = "2.04";
> +   src = fetchFromGitHub {
> +     owner = "micronucleus";
> +     repo = "micronucleus";
> +     rev = "29317ea0c5b55b704a42ad318c52945cf3e2359e";
> +     sha256 = "14msy9amlbflw5mqrbs57b7bby3nsgx43srr7215zyhfdgsla0in";
> +   } + /commandline;

Use `fetchFromGitHub`, and set `sourceRoot` to `commandline`.
