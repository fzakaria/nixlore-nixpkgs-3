From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook fails to wrap PIEs
Date: Tue, 10 Sep 2019 14:34:48 +0000
Message-ID: <68404.c529965001@nixpkgs.nixlore.dev>
In-Reply-To: <68404@nixpkgs.nixlore.dev>
References: <68404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68404#issuecomment-529965001
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess the most obvious way to fix it properly is to get a function to detect if something is a position independent executable and use that in wrapQtAppsHook. A simpler alternative, since there shouldn't be too many occurrences, is to just wrap them manually with
```
dontWrapQtApps = true
preFixup = ''
  wrapQtApp $out/wherever
'';
```
