From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 05 Jun 2020 20:52:18 +0000
Message-ID: <88577.rc436158828@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436128869@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436128869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436158828
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm 0755 $src/contrib/${lname}.py $out/bin/${lname}.py
> +  '';
> +
> +  meta = sway-unwrapped.meta // {
> +    description = "It makes inactive sway windows trasparent";
> +    homepage    = "https://github.com/swaywm/sway/tree/${sway-unwrapped.version}/contrib";

this is your snippet, it reuses `sway-unwrapped.meta.license`
