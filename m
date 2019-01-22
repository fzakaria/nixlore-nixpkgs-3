From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: 3.2.4 -> 3.3.2 plus new dependencies
Date: Tue, 22 Jan 2019 15:38:02 +0000
Message-ID: <54466.rc249833052@nixpkgs.nixlore.dev>
In-Reply-To: <54466.rc249831527@nixpkgs.nixlore.dev>
References: <54466@nixpkgs.nixlore.dev> <54466.rc249831527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54466#discussion_r249833052
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorpcx/default.nix b/pkgs/development/python-modules/aiorpcx/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1p88k15jh0d2a18pnnbfcamsqi2bxvmmhpizmdlxfdxf8vy5ggyj";
> +  };
> +
> +  propagatedBuildInputs = [ attrs ];
> +
> +  disabled = pythonOlder "3.6";
> +
> +  # Checks needs internet access

I spotted a remote address used here : https://github.com/kyuupichan/aiorpcX/blob/d8568f6c1865d1927034e05807a412b08c6d7526/tests/test_socks.py#L15
