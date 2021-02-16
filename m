From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Tue, 16 Feb 2021 00:26:16 +0000
Message-ID: <84068.rc576481836@nixpkgs.nixlore.dev>
In-Reply-To: <84068.rc531473439@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.rc531473439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r576481836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala-runners/default.nix b/pkgs/development/compilers/scala-runners/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, jre, coursier }:
> +
> +let 
> +  name = "scala-runners";
> +  owner = "dwijnand";
> +in stdenv.mkDerivation {
> +  inherit name;

@hrhino the convention I follow and I think is the best way to deal is
```
pname = "<name of software>";
version = "unstable-${date of the commit in the format YYYY-MM-DD}";
```
