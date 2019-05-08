From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 08 May 2019 22:50:49 +0000
Message-ID: <61146.c490680163@nixpkgs.nixlore.dev>
In-Reply-To: <61146@nixpkgs.nixlore.dev>
References: <61146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61146#issuecomment-490680163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want something like the following for cbz support:

```nix
  postFixup = ''
    wrapProgram $out/bin/kcc --prefix PATH : ${ lib.makeBinPath [ p7zip ]}
  '';
```
