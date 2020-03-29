From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sun, 29 Mar 2020 05:51:03 +0000
Message-ID: <76420.rc399749776@nixpkgs.nixlore.dev>
In-Reply-To: <76420.patch.d037e64ef6c8@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev> <76420.patch.d037e64ef6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#discussion_r399749776
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    in map (f: dir + ("/" + f)) files;
> +in {
> +  stable = mkFlutter {
> +    pname = "flutter";
> +    channel = "stable";
> +    version = "1.12.13+hotfix.8";
> +    sha256Hash = "01ik4xckr3fp65sq4g0g6wy5b9i0r49l643xmbxa6z9k21sby46d";
> +    patches = getPatches ./patches/stable;

Can you symlink patches that are the same?
