From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Tue, 26 Feb 2019 15:11:57 +0000
Message-ID: <56273.c467476091@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-467476091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, their build system is terrible:

They expect the dependencies to be installed in their own directory:

https://github.com/chunying/gaminganywhere/blob/a8e1e2f1904ac0244033e1acb1c98afbb654c16e/deps.src/Makefile.ubuntu#L36

And then they install the package to build directory:

https://github.com/chunying/gaminganywhere/blob/a8e1e2f1904ac0244033e1acb1c98afbb654c16e/ga/server/periodic/Makefile#L37

You will need something like

```nix
postInstall = ''
    cp -r bin $out/bin
'';
```
