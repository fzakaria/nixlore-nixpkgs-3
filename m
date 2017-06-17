From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: 4.2.1 -> 4.3.0
Date: Sat, 17 Jun 2017 11:07:23 +0000
Message-ID: <26627.rc122566535@nixpkgs.nixlore.dev>
In-Reply-To: <26627.patch.5a0d48f925b6@nixpkgs.nixlore.dev>
References: <26627@nixpkgs.nixlore.dev> <26627.patch.5a0d48f925b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26627#discussion_r122566535
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/qtcreator/default.nix b/pkgs/development/qtcreator/default.nix
> @@ -36,18 +36,6 @@ stdenv.mkDerivation rec {
>    '';
> 
>    postInstall = ''
> -    # Install desktop file
> -    mkdir -p "$out/share/applications"
> -    cat > "$out/share/applications/qtcreator.desktop" << __EOF__
> -    [Desktop Entry]
> -    Exec=$out/bin/qtcreator

What about patching the full exe path into the distributed desktop file?
