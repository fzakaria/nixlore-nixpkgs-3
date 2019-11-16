From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechatScripts.weechat-matrix: init at unstable-2019-11-10
Date: Sat, 16 Nov 2019 02:30:48 +0000
Message-ID: <73460.rc347071707@nixpkgs.nixlore.dev>
In-Reply-To: <73460.patch.8efa73b8cc21@nixpkgs.nixlore.dev>
References: <73460@nixpkgs.nixlore.dev> <73460.patch.8efa73b8cc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73460#discussion_r347071707
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cp $src/main.py $out/share/matrix.py
> +
> +    cp $src/contrib/matrix_upload $out/bin/
> +    substituteInPlace $out/bin/matrix_upload \
> +      --replace '/usr/bin/env -S python3 -u' '${matrixUploadPython}/bin/python -u' 
> +  
> +    mkdir -p $out/lib/${python.libPrefix}/site-packages
> +    cp -r $src/matrix $out/lib/${python.libPrefix}/site-packages/matrix

```suggestion
    cp -r $src/matrix $out/${python.sitePackages}/matrix
```
