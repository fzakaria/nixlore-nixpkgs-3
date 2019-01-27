From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 11:44:22 +0000
Message-ID: <54659.rc251232357@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251232357
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/trivial-builders.xml b/doc/functions/trivial-builders.xml
> @@ -0,0 +1,84 @@
> [...]
> +     This can be used to put many derivations into the same directory
> +     structure. It works by creating a new derivation and adding
> +     symlinks to each of the paths listed. It expects two arguments,
> +     <literal>name</literal>, and <literal>paths</literal>.
> +     <literal>name</literal> is the name used in the Nix store path
> +     for the created derivation. <literal>paths</literal> is a list of
> +     paths that will be symlinked. These paths can be to Nix store
> +     derivations or any other directory.

Really any other directory? Surely they will be incorporated into the nix store, otherwise lndir will not work. This reads as though you can have a symlink farm that includes /usr subdirectories and such.
