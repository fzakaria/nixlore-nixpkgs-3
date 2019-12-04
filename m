From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mkldnn
Date: Wed, 04 Dec 2019 10:29:54 +0000
Message-ID: <67982.c561578305@nixpkgs.nixlore.dev>
In-Reply-To: <67982@nixpkgs.nixlore.dev>
References: <67982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67982#issuecomment-561578305
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ stdenv, fetchFromGitHub, cmake, doxygen, graphviz, git, mkl }:
stdenv.mkDerivation rec {
  pname = "mkl-dnn";
  version = "0.21";
  src = fetchFromGitHub {
    owner = "intel";
    repo = pname;
    rev = "v${version}";
    sha256 = "1b7nb28spxvphw1gfq2bmjn1kgpi718piskzzc4ldwrczxq9ykvh";
  };
  postPatch = ''
    sed -i 's$ /bin/bash$ ${stdenv.shell}$g' tests/CMakeLists.txt
  '';
  cmakeFlags = "-DCMAKE_PROJECT_VERSION=v${version}";
  nativeBuildInputs = [ cmake doxygen graphviz ];
  buildInputs = [ mkl ];
}
```
