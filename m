From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Sun, 14 Apr 2019 15:11:29 +0000
Message-ID: <59332.rc275161350@nixpkgs.nixlore.dev>
In-Reply-To: <59332.rc275156555@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev> <59332.rc275156555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#discussion_r275161350
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,34 +1,37 @@
> [...]
> -  installFlags = "HOME=\${out} install-doc";
> +  preConfigure = ''
> +    substituteInPlace setup.py \
> +      --replace "process = subprocess.Popen(cmd, stdout=subprocess.PIPE)" "" \
> +      --replace "version = process.communicate()[0].strip()" 'version = "v${version}"'
> +  '';
>  
>    postInstall = ''

Oops, you can ignore this comment because it wasn't meant to be posted :innocent:
