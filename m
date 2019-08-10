From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: fix QT wrapping
Date: Sat, 10 Aug 2019 11:19:25 +0000
Message-ID: <66322.c520141053@nixpkgs.nixlore.dev>
In-Reply-To: <66322@nixpkgs.nixlore.dev>
References: <66322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66322#issuecomment-520141053
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can avoid the double wrapping safely by doing this instead:

add
```
 "\${qtWrapperArgs[@]}"
```

to `makeWrapperArgs`. That way the wrapper that `buildPythonApplication` creates will have all the arguments from qt's setup hook. 

Also you don't need to include `wrapQtAppsHook` when using `mkDerivationWith` since it'll include it automatically.
