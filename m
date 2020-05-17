From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 16:52:57 +0000
Message-ID: <75435.rc426281883@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426281883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -46,23 +74,27 @@ stdenv.mkDerivation rec {
> [...]
> -    "--sysconfdir=${placeholder "out"}/etc"
> -    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
> +  mesonFlags = [
> +    "-Dgtk_doc=true"
> +    "-Dpam_modules_dir=${placeholder "out"}/lib/security"
> +    "-Dsysconfdir=${placeholder "out"}/etc"
> +    "-Ddbus_service_dir=${placeholder "out"}/share/dbus-1/system-services"
> +    "-Dpolicydir=${placeholder "out"}/share/polkit-1/actions"

`WARNING: Unknown options: "policydir"
`
