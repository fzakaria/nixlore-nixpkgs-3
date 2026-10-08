From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Thu, 08 Oct 2026 07:04:07 +0000
Message-ID: <567590.rc4215949028@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4195432663@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4195432663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4215949028
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008070407.4Zz0QckQH836wwH0YUsu5ELWUjIx5j1-RDN0IpaqxPw@z>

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

It is still here [in the tagged update](https://github.com/ronaldoussoren/pyobjc/blob/v12.2.2/pyobjc-framework-SystemConfiguration/PyObjCTest/test_scdynamicstorecopydhcpinfo.py). Also still on `main`.

But since we need to skip the entire test file (the file contains only one fixture), so a simpler fix might be just to delete the file instead of the crafted substitution.
