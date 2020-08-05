From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add huggingface's tokenizers Python library
Date: Wed, 05 Aug 2020 05:18:30 +0000
Message-ID: <87059.c668985615@nixpkgs.nixlore.dev>
In-Reply-To: <87059@nixpkgs.nixlore.dev>
References: <87059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87059#issuecomment-668985615
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mstone thanks! 
I am using this workaround in my overlay.

```
tokenizers = self.callPackage ({ buildPythonPackage, fetchurl }:
        buildPythonPackage rec {
          pname = "tokenizers";
          version = "0.8.1";

          format = "wheel";

          src = fetchurl {
            url =
  "https://files.pythonhosted.org/packages/25/fc/775a802d0d59707a0a6448b0457c7222bd3d65a8232fbd02d904bae255b5/tokenizers-0.8.1-cp37-cp37m-manylinux1_x86_64.whl";
            sha256 = "1h0hqqn7fm596w235z7vra4jlvlb7bgsdfcw9fccyj24b3ln220g";
          };
        }) { };
```
