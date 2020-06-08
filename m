From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Mon, 08 Jun 2020 10:39:35 +0000
Message-ID: <88577.rc436604821@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436595901@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436595901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436604821
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,104 @@
> [...]
> +  propagatedBuildInputs = [ python3Packages.i3ipc ];
> +
> +  installPhase = ''
> +    install -Dm 0755 $src/contrib/${lname}.py $out/bin/${lname}.py
> +  '';
> +
> +  meta = sway-unwrapped.meta // {
> +    description = "It makes inactive sway windows trasparent";

doh, thanks for catching that
