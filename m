From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package kissfft
Date: Mon, 06 Apr 2020 06:02:35 +0000
Message-ID: <84434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84434
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed by `qm-dsp` but not ready at the moment:

* https://github.com/mborgerding/kissfft/pull/38
* https://github.com/mborgerding/kissfft/issues/36

Prototype:

```nix
{ stdenv
, fetchFromGitHub
}:

stdenv.mkDerivation rec {
  pname = "kissfft";
  version = "131";

  src = fetchFromGitHub {
    owner = "mborgerding";
    repo = pname;
    rev = "v${version}";
    sha256 = "4lmRyBzW4H5wXb0EpgAp/hbaE2SslB6rAJyyLLbCtSs=";
  };

  makeFlags = [
    "PREFIX=${placeholder "out"}"
  ];

  meta = with stdenv.lib; {
    description = "A mixed-radix Fast Fourier Transform based up on the KISS principle";
    homepage = "https://github.com/mborgerding/kissfft";
    license = licenses.bsd3;
    maintainers = [ ];
    platforms = platforms.linux;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84434
