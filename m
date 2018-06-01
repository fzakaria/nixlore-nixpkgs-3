From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Fri, 01 Jun 2018 19:31:12 +0000
Message-ID: <41242.rc192494349@nixpkgs.nixlore.dev>
In-Reply-To: <41242.patch.7e6d315a89f2@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev> <41242.patch.7e6d315a89f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#discussion_r192494349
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

Sorry for the incremental review, but I just noticed that TERM is set for linux. It currently does not like screen as a terminal, however if we add workaround should it not better be `xterm`, because I suppose most people are using a graphical terminal that can be resized rather a virtual console.

Is less as pager strictly required? An alternative could be to only set less if no other PAGER is specified.
