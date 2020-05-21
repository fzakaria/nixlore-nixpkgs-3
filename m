From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Thu, 21 May 2020 16:40:01 +0000
Message-ID: <88093.rc428774172@nixpkgs.nixlore.dev>
In-Reply-To: <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r428774172
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  version = "1.16.1";
> +  name = "swapspace-${version}";
> +
> +  src = fetchgit {
> +    url = "https://github.com/Tookmund/Swapspace.git";
> +    rev = "refs/tags/v${version}";

`rev` can be the tag directly. `rev = "v${version}";`.
