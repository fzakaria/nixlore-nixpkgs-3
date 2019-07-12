From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Fri, 12 Jul 2019 15:28:34 +0000
Message-ID: <64669.rc303034156@nixpkgs.nixlore.dev>
In-Reply-To: <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
References: <64669@nixpkgs.nixlore.dev> <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669#discussion_r303034156
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sortmerna/default.nix b/pkgs/applications/science/biology/sortmerna/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp {sortmerna,indexdb_rna} $out/bin
> +    cp scripts/{merge-paired-reads.sh,unmerge-paired-reads.sh}  $out/bin
> +  '';
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "SortMeRNA is a program tool for filtering, mapping and OTU-picking NGS reads in metatranscriptomic and metagenomic data.";
> +    license = licenses.lgpl;

```suggestion
    license = licenses.lgpl3;
```
