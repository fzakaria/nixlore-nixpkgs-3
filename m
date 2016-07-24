From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Sun, 24 Jul 2016 09:16:20 +0000
Message-ID: <17162.c234766642@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-234766642
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually this is done by using `makeWrapper`:

```
let
  binPath = lib.makeBinPath [ stdenv.cc ];
in stdenv.mkDerivation {
  ....
  nativeBuildInputs = [ makeWrapper ];
  ...
  postInstall = ''
    wrapProgram $out/bin/foo \
      --prefix PATH : ${binPath}
  '';
}
```
