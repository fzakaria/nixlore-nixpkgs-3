From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Mon, 26 Feb 2018 11:26:38 +0000
Message-ID: <35569.rc170562353@nixpkgs.nixlore.dev>
In-Reply-To: <35569.rc170462212@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev> <35569.rc170462212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#discussion_r170562353
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/diceware/default.nix b/pkgs/tools/security/diceware/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "diceware";
> +  version = "0.9.3";
> +  name = "${pname}-${version}";
> +
> +  doCheck = false;

Basically, the latest release has a bug in a test: the test [checks for the current year's date](https://github.com/ulif/diceware/blob/cbdfbac8e6c7d8c7c6dff027e4d8ab2714b1dfa2/tests/test_diceware.py#L258), but the [fix](https://github.com/ulif/diceware/commit/5f37b234aea5252863f604ed1227608e1d5536b4) hasn't been released yet.

So I can either fetch a more recent version, patch the code, patch the test, or disable tests.

Which way is best?
