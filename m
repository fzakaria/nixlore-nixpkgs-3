From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-extras: 4.7.0 -> 5.0.0
Date: Sun, 10 Nov 2019 11:32:27 +0000
Message-ID: <70210.rc344486569@nixpkgs.nixlore.dev>
In-Reply-To: <70210.patch.6d9280ea0f71@nixpkgs.nixlore.dev>
References: <70210@nixpkgs.nixlore.dev> <70210.patch.6d9280ea0f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70210#discussion_r344486569
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-extras/default.nix b/pkgs/applications/version-management/git-and-tools/git-extras/default.nix
> @@ -1,16 +1,22 @@
> [...]
> +
>    dontBuild = true;
>  
> +  preInstall = ''
> +    patchShebangs .
> +  '';
> +
>    installFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];

From upstream install doc and a quick local test, it installs everything in the nix store as expected with just PREFIX flag
```nix
  installFlags = [ "PREFIX=${placeholder "out"}" ];
```
