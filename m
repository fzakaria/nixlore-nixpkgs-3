From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Sun, 14 Apr 2019 13:16:06 +0000
Message-ID: <59332.rc275156569@nixpkgs.nixlore.dev>
In-Reply-To: <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev> <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#discussion_r275156569
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,34 +1,37 @@
> [...]
>  
>    doCheck = false;
>  
> -  installFlags = "HOME=\${out} install-doc";
> +  preConfigure = ''
> +    substituteInPlace setup.py \
> +      --replace "process = subprocess.Popen(cmd, stdout=subprocess.PIPE)" "" \
> +      --replace "version = process.communicate()[0].strip()" 'version = "v${version}"'

I you're going to do this, can you use a patch in  `patches`?
