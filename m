From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: init at 6.3.6_1
Date: Tue, 30 Oct 2018 13:42:45 +0000
Message-ID: <49352.rc229309675@nixpkgs.nixlore.dev>
In-Reply-To: <49352.patch.06acfb853fb6@nixpkgs.nixlore.dev>
References: <49352@nixpkgs.nixlore.dev> <49352.patch.06acfb853fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49352#discussion_r229309675
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +      tar xf nxclient.tar.gz
> +      tar xf nxplayer.tar.gz
> +      rm $(find . -maxdepth 1 -type f)
> +    '';
> +  
> +    buildPhase = ":";
> +
> +    buildInputs = [ file ];

If you only need `file` for the install phase and preFixup hook then it should be in `nativeBuildInputs`
