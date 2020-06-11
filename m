From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Thu, 11 Jun 2020 06:19:31 +0000
Message-ID: <88577.rc438565626@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc438365645@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc438365645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r438565626
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,105 @@
> [...]
> +  format = "other";
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  propagatedBuildInputs = [ python3Packages.i3ipc ];
> +
> +  installPhase = ''
> +    install -Dm 0755 $src/contrib/${lname}.py $out/bin/${lname}.py

mostly to remind the user that it's just a python script, in part because it doesn't behave exactly as i expected on multi-monitor setups
primeos' original package for this also had the extension and it doesn't stop tab completion

i had some fun with bash which says there's
173
`nix-locate '.py' | grep "\/bin\/.*\.py$" | grep -ve "\/lib\/" -e "python.*Packages" -e ".*-wrapped" | awk '{print $1}' | uniq | wc -l`

packages shipping something with `.py` in `bin/`
which seems like fair justification for keeping the upstream name
