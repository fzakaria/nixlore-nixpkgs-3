From: "kidd" <kidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask doesn't work with nix-shell
Date: Thu, 26 Jul 2018 15:57:34 +0000
Message-ID: <42924.c408146521@nixpkgs.nixlore.dev>
In-Reply-To: <42924@nixpkgs.nixlore.dev>
References: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-408146521
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-402311690 , how exactly should I add that postPatch phase for werkzeug in the default.nix?  I'm still very new writing nix expressions :(.  Any chance at completing this default.nix from the OP?
```
with import<nixpkgs> {};
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
  python3
  python36Packages.flask
  ];
}
```
Thanks!
