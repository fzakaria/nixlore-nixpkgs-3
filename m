From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Sun, 28 Oct 2018 16:23:34 +0000
Message-ID: <49283.rc228755047@nixpkgs.nixlore.dev>
In-Reply-To: <49283.rc228728419@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev> <49283.rc228728419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#discussion_r228755047
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/solr/default.nix b/pkgs/servers/search/solr/default.nix
> @@ -1,28 +1,35 @@
> [...]
>    src = fetchurl {
>      url = "mirror://apache/lucene/solr/${version}/solr-${version}.tgz";
> -    sha256 = "1dp269jka4q62qhv47j91wsrsnbxfn23lsx6qcycbijrlyh28w5c";
> +    sha256 = "1g6f58j2pzb73phj4hfri9mj7vmql72by7w3xrbq1pbnqgzxmhpa";
>    };
>  
> -  phases = [ "unpackPhase" "installPhase" ];
> +  buildInputs = [ makeWrapper ];

After reading the documentation for nativeBuildInputs again I believe you are correct. Thank you.
