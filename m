From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox configurable
Date: Wed, 27 Mar 2019 08:28:59 +0000
Message-ID: <58195.rc269448523@nixpkgs.nixlore.dev>
In-Reply-To: <58195.rc269388634@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev> <58195.rc269388634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195#discussion_r269448523
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -309,6 +309,13 @@ stdenv.mkDerivation rec {
> [...]
>      # Needed to find Mozilla runtime
>      gappsWrapperArgs+=(--argv0 "$out/bin/.${binaryName}-wrapped")
> +  '' + lib.optionalString (stdenv.isLinux && installAutoConfig) ''
> +    # Prepare for autoconfig
> +    mkdir -p "$out/lib/firefox/defaults/pref"
> +    cat > "$out/lib/firefox/defaults/pref/autoconfig.js" <<EOF
> +      pref("general.config.filename", "mozilla.cfg");
> +      pref("general.config.obscure_value", 0);

I think «prepare» is in terms of Nixpkgs-time, i.e. check that autoconfig works so that another change can actually introduce customisable autoconfig.
