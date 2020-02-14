From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywick: init at 0.5.6
Date: Fri, 14 Feb 2020 07:02:42 +0000
Message-ID: <78733.rc379276472@nixpkgs.nixlore.dev>
In-Reply-To: <78733.patch.6d507656a357@nixpkgs.nixlore.dev>
References: <78733@nixpkgs.nixlore.dev> <78733.patch.6d507656a357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78733#discussion_r379276472
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywick/default.nix b/pkgs/development/python-modules/pywick/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "1gmlifnv9kji0d1jwg1pa8d96zg48w17qg0sgxwy1y1jf3hn37bm";
> +  };
> +
> +  propagatedBuildInputs = [ h5py hickle numpy pandas pillow six pytorch torchvision tqdm ];
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    runHook preCheck

runHooks aren't really needed for checkPhase, but if you want to leave them, that's fine.
