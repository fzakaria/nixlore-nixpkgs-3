From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ecos: init at 2.0.7.post1
Date: Thu, 30 Jan 2020 18:57:11 +0000
Message-ID: <78882.rc373132172@nixpkgs.nixlore.dev>
In-Reply-To: <78882.rc373121608@nixpkgs.nixlore.dev>
References: <78882@nixpkgs.nixlore.dev> <78882.rc373121608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78882#discussion_r373132172
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ecos/default.nix b/pkgs/development/python-modules/ecos/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, scipy
> +  # check inputs
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ecos";
> +  version = "2.0.7.post1";

https://github.com/embotech/ecos-python/#what-happened-to-207

> Because version-syncing ECOS and ECOS-Python can be tricky, the 2.0.7 version did not incorporate some minor changes to ECOS. In an ill-advised move, the release was deleted in hopes it could be re-uploaded, despite plenty warnings stating otherwise.
> 
> Instead, a post release has been made that contains identical content to the 2.0.7 release. Generally, pip should pick up the post release for 2.0.7 and any dependencies such as pip install "ecos>=2.0.5" should still work as expected.
