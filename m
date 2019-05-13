From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Mon, 13 May 2019 10:02:45 +0000
Message-ID: <34376.c491759375@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-491759375
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hokay. In case it helps anyone else, I've been just downloading the static builds provided by pandoc, for example:

```nix
stdenv.mkDerivation {
  name = "pandoc";
  propagatedBuildInputs = [texlive.combined.scheme-basic];
  src = fetchTarball {
    url = https://github.com/jgm/pandoc/releases/download/2.5/pandoc-2.5-linux.tar.gz;
    sha256 = "1zi7d14cjpnf9xf7s71l0q26aw8xdnshciyx9ygl1as04g1yykr8";
  };
  buildPhase = "true";
  installPhase = ''
    mkdir -p $out/bin
    cp bin/pandoc $out/bin
  '';
}
```
