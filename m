From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Sun, 03 Jun 2018 10:42:51 +0000
Message-ID: <41242.rc192584998@nixpkgs.nixlore.dev>
In-Reply-To: <41242.rc192494349@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev> <41242.rc192494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#discussion_r192584998
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/powershell
> +    cp -r * $out/share/powershell
> +    rm $out/share/powershell/DELETE_ME_TO_DISABLE_CONSOLEHOST_TELEMETRY
> +    makeWrapper $out/share/powershell/pwsh $out/bin/pwsh --prefix ${platformLdLibraryPath} : "${stdenv.lib.makeLibraryPath [ libunwind libuuid icu openssl curl ]}" \
> +                                           --set PAGER ${less}/bin/less --set TERM linux

Ok. Please add the TODO then.
