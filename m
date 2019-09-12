From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: use qt5's mkDerivation
Date: Thu, 12 Sep 2019 16:05:18 +0000
Message-ID: <68592.c530894577@nixpkgs.nixlore.dev>
In-Reply-To: <68592@nixpkgs.nixlore.dev>
References: <68592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68592#issuecomment-530894577
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This
```
 wrapProgram "$out/bin/lyx" \
      --prefix PATH : '${python}/bin'
```

is going to prevent the application from being wrapped, as wrapQtAppsHook only wraps ELF executables.

We can change this to
```
qtWrapperArgs = [
  " --prefix PATH : '${python}/bin'"
];
```
