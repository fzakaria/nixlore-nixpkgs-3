From: "nilsherzig" <nilsherzig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radare2 with Ghidra
Date: Tue, 13 Jun 2023 20:26:53 +0000
Message-ID: <86448.c1589975295@nixpkgs.nixlore.dev>
In-Reply-To: <86448@nixpkgs.nixlore.dev>
References: <86448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86448#issuecomment-1589975295
X-GitHub-Login: nilsherzig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ cat > shell.nix <<EOF
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    radare2
  ];
  nativeBuildInputs = [
    cmake bison flex
    pkgconfig
  ];
}
EOF
$ nix-shell
$ r2pm -ci r2ghidra
```
worked for me (no other actions needed r2 can find the plugin and start decompiling)
