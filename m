From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weasyprint: init at 45
Date: Mon, 11 Mar 2019 14:25:00 +0000
Message-ID: <57377.rc264255968@nixpkgs.nixlore.dev>
In-Reply-To: <57377.rc264211287@nixpkgs.nixlore.dev>
References: <57377@nixpkgs.nixlore.dev> <57377.rc264211287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57377#discussion_r264255968
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "WeasyPrint";
> +  version = "45";
> +  disabled = !isPy3k;
> +
> +  doCheck = false;
> +  propagatedBuildInputs = [ cairosvg pyphen cffi cssselect lxml html5lib tinycss pygobject2 pytestrunner ];

I've moved them.
