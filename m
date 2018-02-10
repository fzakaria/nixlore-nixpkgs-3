From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 14:05:33 +0000
Message-ID: <34809.rc167399857@nixpkgs.nixlore.dev>
In-Reply-To: <34809.patch.230b640ea612@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev> <34809.patch.230b640ea612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#discussion_r167399857
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10553,21 +10553,11 @@ in {
> [...]
> -      url = "mirror://pypi/m/msgpack-python/${name}.tar.gz";
> -      sha256 = "0syd7bs83qs9qmxw540jbgsildbqk4yb57fmrlns1021llli402y";
> -    };
> -
> -    checkPhase = ''
> -      py.test
> + msgpack-python = self.msgpack.overridePythonAttrs {
> +    pname = "msgpack-python";

2 space indentation
