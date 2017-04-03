From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivation inputs determined by another derivation? (metaprogramming question)
Date: Mon, 03 Apr 2017 11:55:53 +0000
Message-ID: <24590.c291121979@nixpkgs.nixlore.dev>
In-Reply-To: <24590@nixpkgs.nixlore.dev>
References: <24590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24590#issuecomment-291121979
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a feature that does just that, named "import from derivation": you can do `import "${foo}/bar.nix"`.

EDIT: But there is a problem if the remote file changes dynamically. IFD works if you change the checksum, but in case you essentially need to check if the file changed each time you can't do this in Nix currently. [Intensional strore model](https://github.com/NixOS/nix/issues/296) would help I imagine, but it's a long way to go.

EDIT2: Actually you can! `builtins.fetchurl "http://foo.bar"` will do just what you want (download the file each time).
