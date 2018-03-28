From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Wed, 28 Mar 2018 13:38:14 +0000
Message-ID: <34296.rc177751731@nixpkgs.nixlore.dev>
In-Reply-To: <34296.rc170121183@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.rc170121183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r177751731
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misaka/default.nix b/pkgs/development/python-modules/misaka/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1yqrq3a5rracirmvk52n28nn6ckdaz897gnigv89a9gmyn87sqw7";
> +  };
> +
> +  propagatedBuildInputs = [ cffi ];
> +
> +  doCheck = false;

...I actually don't remember why I did this. It tests fine. Removing it now.
