From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llpp: 2018-03-02 -> 30
Date: Tue, 18 Dec 2018 03:12:37 +0000
Message-ID: <51313.rc242394904@nixpkgs.nixlore.dev>
In-Reply-To: <51313.patch.3f1e222a8b5e@nixpkgs.nixlore.dev>
References: <51313@nixpkgs.nixlore.dev> <51313.patch.3f1e222a8b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51313#discussion_r242394904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/llpp/fix-build-bash.patch b/pkgs/applications/misc/llpp/fix-build-bash.patch
> @@ -0,0 +1,66 @@
> [...]
> +     local incs1=
> +@@ -90,8 +83,8 @@ mflags() {
> + }
> +
> + overs="$(ocamlc -vnum 2>/dev/null)" || overs=""
> +-test "$overs" = "4.07.0" || {
> +-    url=https://caml.inria.fr/pub/distrib/ocaml-4.07/ocaml-4.07.0.tar.xz
> ++test "$overs" = "4.07.1" || {

It is also a good idea to insert ocaml.version, since this package should not fail on every patch-release bump of ocaml.
