From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrs-gui: init at 2.3.0
Date: Sun, 13 Dec 2026 02:13:49 +0000
Message-ID: <601343.rc4901808830@nixpkgs.nixlore.dev>
In-Reply-To: <601343.patch.1cc85d52cbe4@nixpkgs.nixlore.dev>
References: <601343@nixpkgs.nixlore.dev> <601343.patch.1cc85d52cbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601343#discussion_r4901808830
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213021349.dNYQa54QewC8x6Xf4vojbSbUorfuGTxuJ-WI82X7PEw@z>

> diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --add-needed libvulkan.so.1 \
> +      --add-needed libwayland-client.so.0 \
> +      --add-needed libwayland-egl.so.1
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Isn’t this the default for versionCheckHook
