From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loccount: init
Date: Tue, 21 Mar 2017 21:36:07 +0000
Message-ID: <24106.rc107281949@nixpkgs.nixlore.dev>
In-Reply-To: <24106.rc107260710@nixpkgs.nixlore.dev>
References: <24106@nixpkgs.nixlore.dev> <24106.rc107260710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24106#discussion_r107281949
X-GitHub-Login: calvertvl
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

 where are these fetch commands defined? I tried to find this one but could not...

EDIT: I found them in all_packages.nix, but is there a way to generate a cheatsheet for these? it'd be very useful for all maintainers
