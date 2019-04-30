From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Tue, 30 Apr 2019 07:01:59 +0000
Message-ID: <58834.rc279632417@nixpkgs.nixlore.dev>
In-Reply-To: <58834.rc279294702@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.rc279294702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r279632417
X-GitHub-Login: magenbluten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -106,5 +106,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ cstrahan ma27 ];
> +    broken = true;

actually, the osquery nixpkg is quite outdated. a plugin of osquery ( in the current source ) depends on rocksdb-lite. the plugin expects the lite version of rocksdb to be linkable via -lrocksdb_lite. but since i didn't have time and i didn't understand the osquery nixpkg ( looks quite complicated ) i decided to mark osquery broken. it needs to be repackaged anyways.
