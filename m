From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: build with own zlib again
Date: Wed, 19 Jul 2017 11:15:17 +0000
Message-ID: <27495.rc128217732@nixpkgs.nixlore.dev>
In-Reply-To: <27495.patch.56aa73c4e863@nixpkgs.nixlore.dev>
References: <27495@nixpkgs.nixlore.dev> <27495.patch.56aa73c4e863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27495#discussion_r128217732
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [libiconv zlib popt] ++ stdenv.lib.optional enableACLs acl;

I think we should also remove zlib from `buildInputs` just in case and to avoid confusion.
