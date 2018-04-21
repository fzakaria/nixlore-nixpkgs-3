From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] pijul: 0.8.0 -> 0.10.0
Date: Sat, 21 Apr 2018 15:18:37 +0000
Message-ID: <39287.rc183212120@nixpkgs.nixlore.dev>
In-Reply-To: <39287.rc183205271@nixpkgs.nixlore.dev>
References: <39287@nixpkgs.nixlore.dev> <39287.rc183205271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39287#discussion_r183212120
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -1,24 +1,30 @@
> [...]
> +  version = "0.10.0";
> +
> +  src = fetchCrate {
> +    crateName = "pijul";
> +    version = version;
> +    sha256 = "0q2hmavsnmmpb1lmq774wdz9yy3m7j2j47l0s2n1715yg7pv42jg";
> +    extraPostFetch = ''
> +      cp ${./Cargo.lock} $out/Cargo.lock

This is the hack I also don't want in nixpkgs, it's not needed once the download page has the new version
