From: "hugosena-totvs" <hugosena-totvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] _3code: init at 0.8.4
Date: Tue, 06 Oct 2026 21:23:03 +0000
Message-ID: <544676.rc4200573558@nixpkgs.nixlore.dev>
In-Reply-To: <544676.rc3896337141@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev> <544676.rc3896337141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676#discussion_r4200573558
X-GitHub-Login: hugosena-totvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006212303.LmMYdCEPP4EkyEGdzTJtSfTJJmfydhKYfCDskjTGpVA@z>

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

Yes https://github.com/capocasa/3code/blob/main/threecode.nimble#L6
