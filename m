From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.25.2
Date: Thu, 08 Oct 2026 08:18:45 +0000
Message-ID: <567590.rc4216614822@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4195432663@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4195432663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4216614822
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008081845.WIdJm1TDdRaEvB1J_uVPmwYZeApYtC6WRLfH0z9pSdw@z>

> diff --git a/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix b/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      --replace-fail "-productversion" "-productVersion" \
> +      --replace-fail "/usr/bin/" ""
> +
> +    substituteInPlace PyObjCTest/test_scdynamicstorecopydhcpinfo.py \
> +      --replace-fail '${osImport}' '${osImport}
> +    import unittest' \
> +      --replace-fail '${dhcpInfoTest}' '@unittest.skip("requires a host DHCP lease")
> +    ${dhcpInfoTest}'

Updated to just delete the file in `preCheck`.
