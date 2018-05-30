From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Wed, 30 May 2018 19:57:34 +0000
Message-ID: <41242.rc191902851@nixpkgs.nixlore.dev>
In-Reply-To: <41242.patch.7e6d315a89f2@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev> <41242.patch.7e6d315a89f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#discussion_r191902851
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  makeWrapper $out/pwsh $out/bin/pwsh --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libunwind libuuid icu openssl curl ]}" \
> +                                      --set PAGER ${less}/bin/less --set TERM linux
> +  '';
> +
> +  dontStrip = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "PowerShell Core";

The description should not contain the name. C.f. https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
