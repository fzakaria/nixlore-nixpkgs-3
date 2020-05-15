From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: init at 1.2
Date: Fri, 15 May 2020 13:13:42 +0000
Message-ID: <87875.rc425792286@nixpkgs.nixlore.dev>
In-Reply-To: <87875.patch.b94e8cc448e1@nixpkgs.nixlore.dev>
References: <87875@nixpkgs.nixlore.dev> <87875.patch.b94e8cc448e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87875#discussion_r425792286
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jugglinglab/default.nix b/pkgs/tools/misc/jugglinglab/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchgit, jre, makeWrapper, ant, jdk }:
> +stdenv.mkDerivation rec {
> +  major= "1";
> +  minor = "2";
> +  version = "${major}.${minor}";

Looks like the most recent version is 1.2.1 and the program gives me a pop-up saying that there is an update. So I would suggest an update ;)

Minor nit-pick: since you are not really using major/minor version info for anything other than the version, I would collapse this down to `version = "1.2.1"`, as it makes the code easier to follow.
