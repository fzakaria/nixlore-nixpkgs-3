From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package javacpp-presets
Date: Thu, 13 Oct 2016 00:34:52 +0000
Message-ID: <19501.c253378649@nixpkgs.nixlore.dev>
In-Reply-To: <19501@nixpkgs.nixlore.dev>
References: <19501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19501#issuecomment-253378649
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my very first attempt:

``` nix
{ stdenv, fetchFromGitHub, maven }:

stdenv.mkDerivation rec {
  name = "javacpp-${version}";
  version = "1.2.4";  

  src = fetchFromGitHub {
    owner = "bytedeco";
    repo = "javacpp";
    rev = version;
    sha256 = "0xd7k0aw2yzxb1yc3wqlmaqi3qn9v9w9x4n4wm0h3jhv68bcrfig";
  };

  nativeBuildInputs = [ maven ];

  buildInputs = [ ];

  buildPhase = ''
    mvn compile
  '';

  # other stuff to install

  meta = with stdenv.lib; {
    homepage = https://github.com/bytedeco/javacpp;
    description = "Efficient access to native C++ inside Java";
    license = licenses.asl20;
    platforms = platforms.unix;
    maintainers = [ maintainers.romildo ];
  };
}
```

Building this expression gives:

```
[ERROR] Could not create local repository at /var/empty/.m2/repository -> [Help 1]
```
