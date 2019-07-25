From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix x2goclient startup
Date: Thu, 25 Jul 2019 21:37:02 +0000
Message-ID: <65323.rc307511773@nixpkgs.nixlore.dev>
In-Reply-To: <65323.rc306677887@nixpkgs.nixlore.dev>
References: <65323@nixpkgs.nixlore.dev> <65323.rc306677887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65323#discussion_r307511773
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goclient/default.nix b/pkgs/applications/networking/remote/x2goclient/default.nix
> @@ -29,7 +29,9 @@ stdenv.mkDerivation rec {
>  
>    installTargets = [ "install_client" "install_man" ];
>    postInstall = ''
> -    wrapProgram "$out/bin/x2goclient" --suffix PATH : "${nx-libs}/bin:${openssh}/libexec";
> +    wrapProgram "$out/bin/x2goclient" \
> +      --suffix PATH : "${nx-libs}/bin:${openssh}/libexec" \
> +      --prefix QT_PLUGIN_PATH : ${qtbase}/${qtbase.qtPluginPrefix}

Yes, much cleaner. Fixed.
