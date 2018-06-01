From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Fri, 01 Jun 2018 10:17:32 +0000
Message-ID: <41242.rc192354741@nixpkgs.nixlore.dev>
In-Reply-To: <41242.patch.7e6d315a89f2@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev> <41242.patch.7e6d315a89f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#discussion_r192354741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  buildInputs = [ autoPatchelfHook makeWrapper ];
> +  propagatedBuildInputs = [ libunwind libuuid icu curl cacert less openssl ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r * $out

Can you move the content to `$out/share/powershell` instead? Otherwise it may clutter nix profiles with useless files.
