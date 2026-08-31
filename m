From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] _3code: init at 0.8.4
Date: Mon, 31 Aug 2026 16:25:35 +0000
Message-ID: <544676.rc3896337141@nixpkgs.nixlore.dev>
In-Reply-To: <544676.patch.553c5124ce2d@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev> <544676.patch.553c5124ce2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676#discussion_r3896337141
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831162535.XHBvFh5cMMT2W0AUE9O8Y2rc6mbe04EAlEtSfU5JFZI@z>

> diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nimFlags = [
> +    "-d:version=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = false; # Tests are not structured for buildNimPackage's test discovery.
> +
> +  postInstall = ''
> +    mv $out/bin/threecode $out/bin/3code

does upstream use this binary name officially?
