From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-shell: init at 0.1.1
Date: Sun, 24 May 2020 07:03:55 +0000
Message-ID: <85673.rc429606415@nixpkgs.nixlore.dev>
In-Reply-To: <85673.rc429536633@nixpkgs.nixlore.dev>
References: <85673@nixpkgs.nixlore.dev> <85673.rc429536633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85673#discussion_r429606415
X-GitHub-Login: Mic92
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

No the infinite recursion error is actually in NixOS itself. I only get it with a specific NIX_PATH. I don't think it is specific to this program since I am also getting it in other evaluations. I tracked it down to `revisionWithDefault` in `lib/trivial.nix`.
