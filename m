From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loccount: init
Date: Tue, 21 Mar 2017 23:57:52 +0000
Message-ID: <24106.rc107305219@nixpkgs.nixlore.dev>
In-Reply-To: <24106.rc107260710@nixpkgs.nixlore.dev>
References: <24106@nixpkgs.nixlore.dev> <24106.rc107260710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24106#discussion_r107305219
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/loccount/default.nix b/pkgs/development/tools/misc/loccount/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  name = "loccount-${version}";
> +  version = "20170213-${stdenv.lib.strings.substring 0 7 rev}";
> +  rev = "7c45bc55394cd065f6a966110f5f8c3478998e95"; # 1.0 release
> +
> +  goPackagePath = "gitlab.com/esr/loccount";
> +  excludedPackages = "tests";
> +
> +  src = fetchgit {

so far only `fetchFromGitHub` is documented here: https://nixos.org/nixpkgs/manual/#idm140737317581056

You can use `nix-repl`:
```
nix-repl
Welcome to Nix version 1.11.7. Type :? for help.

nix-repl> :l <nixpkgs>
Added 7311 variables.

nix-repl> fetch<TAB>
fetchFromBitbucket  fetchFromSavannah   fetchTarball        fetchcvs            fetchgit            fetchgx             fetchpatch          fetchurl
fetchFromGitHub     fetchHex            fetchadc            fetchdarcs          fetchgitLocal       fetchhg             fetchsvn            fetchurlBoot
fetchFromGitLab     fetchMavenArtifact  fetchbower          fetchegg            fetchgitPrivate     fetchmail           fetchsvnrevision    fetchzip
fetchFromRepoOrCz   fetchNuGet          fetchbzr            fetchfossil         fetchgitrevision    fetchmtn            fetchsvnssh
```
