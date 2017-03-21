From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loccount: init
Date: Tue, 21 Mar 2017 20:04:35 +0000
Message-ID: <24106.rc107260710@nixpkgs.nixlore.dev>
In-Reply-To: <24106.patch.4c4b91d54ea9@nixpkgs.nixlore.dev>
References: <24106@nixpkgs.nixlore.dev> <24106.patch.4c4b91d54ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24106#discussion_r107260710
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

Please use `fetchFromGitLab` here unless this git repo has submodules. Also set `rev=version;`, where `version = "1.0";` (see: https://gitlab.com/esr/loccount/tags)
