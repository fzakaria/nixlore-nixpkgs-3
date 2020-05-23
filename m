From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-shell: init at 0.1.1
Date: Sat, 23 May 2020 11:14:53 +0000
Message-ID: <85673.rc429536981@nixpkgs.nixlore.dev>
In-Reply-To: <85673.rc429536633@nixpkgs.nixlore.dev>
References: <85673@nixpkgs.nixlore.dev> <85673.rc429536633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85673#discussion_r429536981
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-shell/default.nix b/pkgs/tools/virtualization/nixos-shell/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1qk5a01vh6wbbkib8xr57w1j4l3n6xdjd46nsw9bsa444fzlc0wr";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/nixos-shell \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ nix ]}

I'm just wondering if it's worth making this PR a draft because of infinite recursion which I suspect this line is the cause of it.

Perhaps this will work:

```suggestion
      --prefix PATH : ${nix}/bin
```
