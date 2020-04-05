From: "bhougland18" <bhougland18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowchef: init at 0.5.0
Date: Sun, 05 Apr 2020 02:46:45 +0000
Message-ID: <84305.rc403640575@nixpkgs.nixlore.dev>
In-Reply-To: <84305.rc403634794@nixpkgs.nixlore.dev>
References: <84305@nixpkgs.nixlore.dev> <84305.rc403634794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84305#discussion_r403640575
X-GitHub-Login: bhougland18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowchef/default.nix b/pkgs/applications/window-managers/windowchef/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "windowchef";
> +  version = "v0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "tudurom";
> +    repo   = "windowchef";
> +    rev    = version;

I initially had just the version but the build did not work.  The build process can't find the  tar.gz package because the url string include the prefix of v.  Is there a better place to put this?
