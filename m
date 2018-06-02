From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Sat, 02 Jun 2018 01:30:50 +0000
Message-ID: <41242.rc192544271@nixpkgs.nixlore.dev>
In-Reply-To: <41242.rc192494349@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev> <41242.rc192494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#discussion_r192544271
X-GitHub-Login: yrashk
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

As for the pager issue, it appears to be fixed in a preview version of PowerShell (v6.1.0-preview.1 - 2018-03-23) as per their changelog (search for 6144) https://github.com/PowerShell/PowerShell/pull/6144

I suppose we have two options:

* Use a preview build instead of the release
* Keep PAGER set as it is right now but add a TODO: "remove after upgrading to v6.1.0-preview.1 or later" or similar.

Suggestions?
