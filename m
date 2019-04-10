From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc.static breaks gcc
Date: Wed, 10 Apr 2019 15:37:24 +0000
Message-ID: <59267.c481742957@nixpkgs.nixlore.dev>
In-Reply-To: <59267@nixpkgs.nixlore.dev>
References: <59267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59267#issuecomment-481742957
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's some bogus linker script. For instance this works fine:

```
{ pkgs }: let

  hello_c = pkgs.writeText "hello.c" ''
    int main() {
      return 0;
    }
  '';

in pkgs.stdenv.mkDerivation {
  name = "test";
  buildInputs = with pkgs; [ glibc glibc.static ];
  phases = [ "buildPhase" ];
  buildPhase = ''
    gcc ${hello_c} -o $out
  '';
}
```
