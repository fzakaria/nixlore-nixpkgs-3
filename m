From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 3.0.0
Date: Thu, 10 Sep 2020 19:15:49 +0000
Message-ID: <84246.rc486577521@nixpkgs.nixlore.dev>
In-Reply-To: <84246.rc485733432@nixpkgs.nixlore.dev>
References: <84246@nixpkgs.nixlore.dev> <84246.rc485733432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84246#discussion_r486577521
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16185,6 +16185,10 @@ in
>      erlang = erlangR21;
>    };
>  
> +  couchdb3 = callPackage ../servers/http/couchdb/3.0.0.nix {

Here I'd followed the 2.0.0.nix and used it as a template (relevant bellow). I kind of thought the semver made sense, but probably more for versions like 1.X and 4.X than 2 and 3, since couchdb2&couchdb3 don't have so much going on that is likely to accidentally break compatibility between their minor versions. I could rename both files 2.nix and 3.nix?
