From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-adfs: init at 0.12.0
Date: Fri, 13 Jul 2018 03:00:29 +0000
Message-ID: <43458.rc202232447@nixpkgs.nixlore.dev>
In-Reply-To: <43458.patch.86d74a89864d@nixpkgs.nixlore.dev>
References: <43458@nixpkgs.nixlore.dev> <43458.patch.86d74a89864d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43458#discussion_r202232447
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

Click also has quite a few python3 UTF-8 errors in its own test suite, but it happens to be disabled at the moment.  It looks like they're preparing a click 7.0 which might fix a handful of locale issues, but 6.7 is still the latest one available as of now.
