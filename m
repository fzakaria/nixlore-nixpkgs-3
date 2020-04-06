From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Mon, 06 Apr 2020 04:35:01 +0000
Message-ID: <73906.rc403825030@nixpkgs.nixlore.dev>
In-Reply-To: <73906.rc403821218@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev> <73906.rc403821218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#discussion_r403825030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
> @@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./plugins-dir.patch
> +    ./use-new-notifications-default.patch

Yeah, it will need to be done here too since if gala somehow loses the environment, it will fall back to the one from wrappers. But I meant that we could try to re-use the overrides, since that is what they are for – affecting the default value in the compiled schemas.
