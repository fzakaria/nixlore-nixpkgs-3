From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siji: init at 2016-05-14
Date: Mon, 30 Jan 2017 10:30:37 +0000
Message-ID: <22283.rc98412843@nixpkgs.nixlore.dev>
In-Reply-To: <22283.rc98371361@nixpkgs.nixlore.dev>
References: <22283@nixpkgs.nixlore.dev> <22283.rc98371361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22283#discussion_r98412843
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/siji/default.nix b/pkgs/data/fonts/siji/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  name = "siji-${date}";
> +  date = "2016-05-14";
> +
> +  src = fetchgit {

There is also another benefit of `fetchFromGitHub`. If you examine the code of `fetchgit`, it does not fetch the full repo, but only N last commits. So if the repo receives too many new commits, `fetchgit` will fail to checkout to the specified commit as it won't be fetched. (There is a workaround, though.)
