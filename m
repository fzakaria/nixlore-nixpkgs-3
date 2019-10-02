From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.13.1 -> 1.13.2
Date: Wed, 02 Oct 2019 06:57:54 +0000
Message-ID: <68609.rc330395179@nixpkgs.nixlore.dev>
In-Reply-To: <68609.rc329560497@nixpkgs.nixlore.dev>
References: <68609@nixpkgs.nixlore.dev> <68609.rc329560497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68609#discussion_r330395179
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qmapshack/default.nix b/pkgs/applications/misc/qmapshack/default.nix
> @@ -1,12 +1,15 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://bitbucket.org/maproom/qmapshack/downloads/${pname}-${version}.tar.gz";
> -    sha256 = "15x1b2q0hr1vx006f9hjc4cvfjvxvfdwybw32qvczdyc3crq0mc9";
> +  src = fetchFromGitHub {
> +    owner = "Maproom";
> +    repo = pname;
> +    rev = "763cfc149566325cce9e4690cb7b5f986048f86a";

> If I understand it correctly that means that their release tarball is essentially broken?

Yes, it was OK on Bitbucket, but broken on GitHub.

> Wouldn't it be easier to ask the developers to make a another release (with a fully functional tarball)?

I've asked qmapshack maintainer to make a new release, but he's unlikely to want to do it.

Another option here is to use "2019-09-12" version name instead of "1.13.2". So we can use proper 763cfc149566325cce9e4690cb7b5f986048f86a commit without patches.
