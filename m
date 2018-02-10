From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 11:49:25 +0000
Message-ID: <34809.c364646160@nixpkgs.nixlore.dev>
In-Reply-To: <34809@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#issuecomment-364646160
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, actually, the module name has not changed, but the package name has. And that name is relevant for setuptools and pip, sigh.

I suggest having a `msgpack` attribute, and a `msgpack-python` attribute (instead of `msgpack-transitional`).

```
msgpack = callPackage ...;

msgpack-python = super.msgpack.overridePythonAttrs {
  pname = "msgpack-python";
  postPatch = ''
    substituteInPlace setup.py --replace "TRANSITIONAL = False" "TRANSITIONAL = True"
  '';
};

```
