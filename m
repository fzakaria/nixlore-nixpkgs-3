From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 07:48:13 +0000
Message-ID: <70754.rc410050867@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.318ed2f5ae2d@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.318ed2f5ae2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410050867
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/signon-ui/default.nix b/pkgs/development/libraries/signon-ui/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +
> +qt5.mkDerivation rec {
> +  name = "signon-ui";
> +  version = "0.17.02";
> +
> +  src = fetchgit {

`fetchFromGitLab` should also work here, I think it can handle an arbitrary revision like `fetchFromGitHub`.
