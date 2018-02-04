From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Sun, 04 Feb 2018 00:59:02 +0000
Message-ID: <34576.c362870614@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-362870614
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed it can be reproduced even without trying to build racket itself:
```
$ nix-shell --pure -A pkgs.racket --run "gcc -x c -o /dev/null - <<<'
int main() {
  return 0;
}
'"
/nix/store/pqkkw8wrxygzvy8imf69vd6l8bnc6pvm-gcc-wrapper-7.3.0/bin/as: assembler (clang) not installed
```
Is this simply some buildInput missing?
