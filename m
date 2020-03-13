From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navi: init 2.1.1
Date: Fri, 13 Mar 2020 23:01:04 +0000
Message-ID: <82476.rc392521144@nixpkgs.nixlore.dev>
In-Reply-To: <82476.patch.7d6b0f4cfe18@nixpkgs.nixlore.dev>
References: <82476@nixpkgs.nixlore.dev> <82476.patch.7d6b0f4cfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82476#discussion_r392521144
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navi/default.nix b/pkgs/applications/misc/navi/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/navi/
> +    cp -r ./cheats $out/share/navi/
> +    wrapProgram "$out/bin/navi" \
> +      --suffix "PATH" : "${fzf}/bin" \
> +      --suffix "NAVI_PATH" : "$out/share/navi/cheats"
> +  '';
> +  buildInputs = [ fzf makeWrapper ];

fzf probably doesn’t need to be a buildInput at all, and makeWrapper should always be a nativeBuildInput.
