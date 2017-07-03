From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3 man & doc
Date: Mon, 03 Jul 2017 00:13:38 +0000
Message-ID: <27068.rc125195931@nixpkgs.nixlore.dev>
In-Reply-To: <27068.patch.d837f22fdef8@nixpkgs.nixlore.dev>
References: <27068@nixpkgs.nixlore.dev> <27068.patch.d837f22fdef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27068#discussion_r125195931
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/doc-helpers.nix b/pkgs/build-support/doc-helpers.nix
> @@ -0,0 +1,54 @@
> [...]
> +    outpath=$(realpath -Le "$2")
> +    # are there more pages than 0–9?
> +    echo "distributing manpages from \"$folder\" to \"$outpath/man\""
> +    pushd "$folder"
> +    for i in $(seq 0 9); do
> +      for f in $(find -name "*.$i"); do
> +        to="$outpath/man/man$i"
> +        install -D --target-directory "$to" "$f"

Should probably be `-m644`.
