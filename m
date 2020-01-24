From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2p: init at 0.7.0
Date: Fri, 24 Jan 2020 08:27:38 +0000
Message-ID: <77981.rc370517140@nixpkgs.nixlore.dev>
In-Reply-To: <77981.rc368237891@nixpkgs.nixlore.dev>
References: <77981@nixpkgs.nixlore.dev> <77981.rc368237891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77981#discussion_r370517140
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "aria2p";
> +  version = "0.7.0";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0aaricdj4kvd08m5a8f1bjlcndfdsac3mc0wain8fg0m2djsx2pq";
> +  };

Reverted `poetry` changes, using `export HOME=$TMPDIR` instead. Pull-request is much simpler and should work now.
