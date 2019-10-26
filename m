From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfsbackup: init at unstable-2019-03-05
Date: Sat, 26 Oct 2019 09:11:07 +0000
Message-ID: <71284.rc339293216@nixpkgs.nixlore.dev>
In-Reply-To: <71284.patch.0fbf0d12d862@nixpkgs.nixlore.dev>
References: <71284@nixpkgs.nixlore.dev> <71284.patch.0fbf0d12d862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71284#discussion_r339293216
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfsbackup/default.nix b/pkgs/tools/backup/zfsbackup/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoPackage rec {
> +  pname = "zfsbackup";
> +  version = "unstable-2019-03-05";
> +  rev = "78fea6e99f0a5a4c8513d3a3d1d45fb6750cfddf";
> +
> +  goPackagePath = "github.com/someone1/zfsbackup-go";
> +
> +  src = fetchgit {

Since the sources are on GitHub it should be `FetchFromGitHub` here instead of `fetchgit`.
