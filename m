From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfsshell: init at 1.1.0
Date: Mon, 03 Feb 2020 17:22:40 +0000
Message-ID: <79142.rc374233392@nixpkgs.nixlore.dev>
In-Reply-To: <79142.patch.14a416884691@nixpkgs.nixlore.dev>
References: <79142@nixpkgs.nixlore.dev> <79142.patch.14a416884691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79142#discussion_r374233392
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/pfsshell/default.nix b/pkgs/tools/filesystems/pfsshell/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ meson ninja ];
> +  hardeningDisable = [ "all" ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp ./pfsshell $out/bin/pfsshell

What about:
```
postInstall = ''
    install -Dm755 pfsshell -t $out/bin
'';
```
