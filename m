From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: 20150902 -> 1.6.1
Date: Sun, 12 Nov 2017 23:50:41 +0000
Message-ID: <31576.rc150429376@nixpkgs.nixlore.dev>
In-Reply-To: <31576.rc150427743@nixpkgs.nixlore.dev>
References: <31576@nixpkgs.nixlore.dev> <31576.rc150427743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31576#discussion_r150429376
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fdupes/default.nix b/pkgs/tools/misc/fdupes/default.nix
> @@ -1,31 +1,28 @@
> [...]
>      description = "Identifies duplicate files residing within specified directories";
>      longDescription = ''
> -      FDUPES compares inodes' stats, hash sums, and byte by byte file
> -      contents to find duplicate files within a set of directories and
> -      then applies various actions to those sets, e.g.:
> -      * remove some of the duplicates,
> -      * turn all the files in a set into hardlinks.
> +      <literal>fdupes</literal> searches the given path for duplicate files.

Well, there is one package that uses `<literal>`, axolati from #30086, but there is no reason to expect that nixos website will replace it with formatting, and it is easy to check that `nix-env --description` prints it as is. These tags are only used in the documentation postprocessed with xsltproc, which certainly will not work on arbitrary longDescriptions.
