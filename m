From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Fri, 26 Jul 2019 23:18:44 +0000
Message-ID: <64669.rc307937004@nixpkgs.nixlore.dev>
In-Reply-To: <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
References: <64669@nixpkgs.nixlore.dev> <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669#discussion_r307937004
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sortmerna/default.nix b/pkgs/applications/science/biology/sortmerna/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "-DROCKSDB_HOME=${rocksdb}"
> +    "-DRAPIDJSON_HOME=${rapidjson}"
> +  ];
> +
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "SortMeRNA is a program tool for filtering, mapping and OTU-picking NGS reads in metatranscriptomic and metagenomic data.";

```suggestion
    description = "next-generation sequence filtering and alignment tool";
```

We shouldn't have periods at the end of `description` or restate the package name.
Description is from https://github.com/biocore/sortmerna
