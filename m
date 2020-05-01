From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p7zip: fix two CVEs and mark as insecure
Date: Fri, 01 May 2020 12:26:57 +0000
Message-ID: <86417.rc418520947@nixpkgs.nixlore.dev>
In-Reply-To: <86417.rc418266671@nixpkgs.nixlore.dev>
References: <86417@nixpkgs.nixlore.dev> <86417.rc418266671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86417#discussion_r418520947
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./12-CVE-2016-9296.patch
>      ./13-CVE-2017-17969.patch
> +    ./CVE-2018-5996.patch
> +    ./CVE-2018-10115.patch

Possibly, though those patches aren't byte-identical, they look similar to me. I've just pushed a new version where these are downloaded with fetchpatch.
