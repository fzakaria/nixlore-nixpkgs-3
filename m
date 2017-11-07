From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: fix CVE-2017-12836
Date: Tue, 07 Nov 2017 16:09:12 +0000
Message-ID: <31365.rc149419791@nixpkgs.nixlore.dev>
In-Reply-To: <31365.patch.d0c8c66068ff@nixpkgs.nixlore.dev>
References: <31365@nixpkgs.nixlore.dev> <31365.patch.d0c8c66068ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31365#discussion_r149419791
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/cvs/default.nix b/pkgs/applications/version-management/cvs/default.nix
> @@ -11,6 +11,7 @@ stdenv.mkDerivation {
>    patches = [
>      ./getcwd-chroot.patch
>      ./CVE-2012-0804.patch
> +    ./CVE-2017-12836.patch

Could we just `fetchPatch` it?
