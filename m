From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcs: init at 1.13.4
Date: Sun, 05 Apr 2020 09:20:45 +0000
Message-ID: <84287.rc403673658@nixpkgs.nixlore.dev>
In-Reply-To: <84287.patch.6e3319cc950b@nixpkgs.nixlore.dev>
References: <84287@nixpkgs.nixlore.dev> <84287.patch.6e3319cc950b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84287#discussion_r403673658
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vcs/default.nix b/pkgs/applications/video/vcs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchurl {
> +    url = "http://p.outlyer.net/files/vcs/vcs-${version}.bash";
> +    sha256 = "0nhwcpffp3skz24kdfg4445i6j37ks6a0qsbpfd3dbi4vnpa60a0";
> +  };
> +
> +  unpackCmd = "mkdir src; cp $curSrc src/vcs";
> +  patches = [ ./fonts.patch ];
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
