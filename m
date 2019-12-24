From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marvin: 19.23.0 -> 19.27.0
Date: Tue, 24 Dec 2019 04:27:34 +0000
Message-ID: <76311.c568648686@nixpkgs.nixlore.dev>
In-Reply-To: <76311@nixpkgs.nixlore.dev>
References: <76311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76311#issuecomment-568648686
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Maybe it would be ideal if instead of basing the versioning on repology, the new version should be obtained from https://docs.chemaxon.com/display/docs/All+changes+in+reversed+chronological+order. This is a script that I use to obtain the latest version of Marvin at the command-line:
```bash
VER=$(wget -cqO- "https://docs.chemaxon.com/display/docs/All+changes+in+reversed+chronological+order" | sed 's/</\n</g' | grep strong | grep ":" | grep Marvin | head -n 1 | sed 's/.*Marvin //g')
major=$(echo $VER | cut -d '.' -f 1)
minor=$(echo $VER | cut -d '.' -f 2)
pkgvern=$(echo $major.$minor)
```
`$pkgvern` contains the latest version.
