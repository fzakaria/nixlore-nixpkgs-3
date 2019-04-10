From: "iwinux" <iwinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-remote: use buildPythonApplication
Date: Wed, 10 Apr 2019 03:03:08 +0000
Message-ID: <54717.c481514992@nixpkgs.nixlore.dev>
In-Reply-To: <54717@nixpkgs.nixlore.dev>
References: <54717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54717#issuecomment-481514992
X-GitHub-Login: iwinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 use case: a script that communicates with neovim via the `nvr` module.

My current workaround in overlays:

```
  neovim-remote-module = python3Packages.buildPythonPackage {
    inherit (neovim-remote) pname version src propagatedBuildInputs meta;
  };
```
