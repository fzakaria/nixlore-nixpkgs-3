From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Tue, 06 Oct 2026 12:47:39 +0000
Message-ID: <567590.rc4195432663@nixpkgs.nixlore.dev>
In-Reply-To: <567590.patch.23fa5cc4af3b@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.patch.23fa5cc4af3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4195432663
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006124739.XYZj3IyjQBVqv8mvswu2uyw1ajDusSAw7mw4RT5YOUE@z>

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

In the latest version `test_scdynamicstorecopydhcpinfo.py` does not exist.
