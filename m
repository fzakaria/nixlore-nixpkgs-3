From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] real_time_config_quick_scan: init at unstable-2020-01-16
Date: Mon, 03 Aug 2020 17:57:50 +0000
Message-ID: <78998.rc464573609@nixpkgs.nixlore.dev>
In-Reply-To: <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
References: <78998@nixpkgs.nixlore.dev> <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78998#discussion_r464573609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "00l69gzwla9gjv5kpklgxlwnl48wnh8h6w0k8i69qr2cxigg4rhj";
> +  };
> +
> +  buildInputs = [ perlPackages.perl makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.
