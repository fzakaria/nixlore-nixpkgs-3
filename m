From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Thu, 09 Jul 2020 02:28:42 +0000
Message-ID: <86169.rc451928350@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc451902150@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc451902150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r451928350
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopass-ui/default.nix b/pkgs/applications/misc/gopass-ui/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +    jest --testRegex '\.test\.tsx?$'
> +  '';
> +
> +  installPhase = ''
> +    ${if stdenv.isDarwin then ''
> +      declare out_elec_bundle_dir="$out/Applications"
> +      declare out_elec_exe="$out_elec_bundle_dir/Gopass UI.app/Contents/MacOS/Gopass UI"
> +      declare out_elec_asar="$out_elec_bundle_dir/Gopass UI/Contents/Resources/app.asar"

Argh. Indeed, you're right. Fixed this in b70e78d9f4a4116eb6a912bed7e23670c66db3a1.
