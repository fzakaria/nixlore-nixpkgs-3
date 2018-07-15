From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-adfs: init at 0.12.0
Date: Sun, 15 Jul 2018 15:12:48 +0000
Message-ID: <43458.rc202545799@nixpkgs.nixlore.dev>
In-Reply-To: <43458.rc202232447@nixpkgs.nixlore.dev>
References: <43458@nixpkgs.nixlore.dev> <43458.rc202232447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43458#discussion_r202545799
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # Test suite writes files to $HOME/.aws/, or /homeless-shelter if unset
> +  HOME = ".";
> +
> +  checkInputs = [ pytest pytestrunner pytestcov mock ];
> +  propagatedBuildInputs = [ lxml boto3 requests click configparser ];
> +
> +  # Python3 tests fail with UTF-8 issues due to click
> +  doCheck = !isPy3k;

Aha, I was setting `LC_ALL` but passing `locale` to `checkInputs`; thanks for the tip!  It works now.
