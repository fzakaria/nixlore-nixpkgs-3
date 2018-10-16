From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-packer: init at 0.1.2
Date: Tue, 16 Oct 2018 23:25:20 +0000
Message-ID: <48592.rc225739723@nixpkgs.nixlore.dev>
In-Reply-To: <48592.patch.e494e1c4e313@nixpkgs.nixlore.dev>
References: <48592@nixpkgs.nixlore.dev> <48592.patch.e494e1c4e313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48592#discussion_r225739723
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-packer/default.nix b/pkgs/development/python-modules/python-packer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  
> +  # Tests requires network connections, work fun without the sandbox option
> +  doCheck = false;
> +  
> +  #checkInputs = [ tox ];
> +  #checkPhase = ''
> +  #  tox
> +  #'';

as it's questionable if we'll ever get to run these tests (due to the obvious impurity) I guess that we could simply remove this code rather than commenting it.
