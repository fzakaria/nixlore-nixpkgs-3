From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cairomm library has the wrong include paths
Date: Mon, 29 Nov 2021 21:32:33 +0000
Message-ID: <32079.c982042729@nixpkgs.nixlore.dev>
In-Reply-To: <32079@nixpkgs.nixlore.dev>
References: <32079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32079#issuecomment-982042729
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, you need to let nix set that `PKG_CONFIG_PATH` environment variable for you.
Unfortunately this doesn't seem to happen if you just request a shell with the pkg-config package.
But it does work if you write a nix expression. Put the following in a file called `shell.nix`
```
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "env";
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ cairomm ];
}
```
If you now run `nix-shell` then you should get a shell that has `PKG_CONFIG_PATH` set automatically.
Now you can compile like so:
```
g++ `pkg-config --cflags --libs cairomm-1.0` examples/text/text-rotate.cc
```
Note that the default gives you cairomm version 1.14.3
If you want version 1.16 instead then use `buildInputs = [ cairomm_1_16 ];`
You will also need to compile with c++ 17 std, like so:
```
g++ -std=c++17 `pkg-config --cflags --libs cairomm-1.16` examples/text/text-rotate.cc
```
The wiki has more info about using pkg-config: https://nixos.wiki/wiki/C#pkg-config
