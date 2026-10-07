From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Wed, 07 Oct 2026 21:23:39 +0000
Message-ID: <567590.rc4212134632@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4195432663@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4195432663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4212134632
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007212339.d4yPA3QPjc1iHWnKOXQA9_iyBhTzX4O0s_lO4mXBuiI@z>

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

Odd, the substitution didn't fail with the latest version for me, but I'll inspect it more closely. I could probably also convert this to a regular patch, that should still work I think.
