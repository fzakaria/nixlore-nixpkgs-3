From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Blink + dependencies: update 3.0.3 -> 3.2.0
Date: Tue, 10 Sep 2019 14:50:17 +0000
Message-ID: <68405.c529972330@nixpkgs.nixlore.dev>
In-Reply-To: <68405@nixpkgs.nixlore.dev>
References: <68405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68405#issuecomment-529972330
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either of these approaches should work

```
mkDerivationWith python3.pkgs.buildPythonApplication {

  preFixup = ''
    wrapQtApp $out/bin/$executable
  '';
}

mkDerivationWith python3.pkgs.buildPythonApplication {

  dontWrapQtApps = true;

  makeWrapperArgs = [
    "\${qtWrapperArgs[@]}"
  ];
}
```

The first one happens to produce two wrappers, one from python another for qt.
The second one produces one wrapper.
