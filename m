From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 07:44:03 +0000
Message-ID: <70754.rc410048823@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.c39bbf4d3403@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.c39bbf4d3403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410048823
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +qt5.mkDerivation rec {
> +
> +  pname = "signond";
> +  version = "8.60";
> +
> +  src = fetchgit {

It looks like you could use `fetchFromGitLab`, unless there are git submodules. This is generally recommended because it's faster than `fetchgit`.
