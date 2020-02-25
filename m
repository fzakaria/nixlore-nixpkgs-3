From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem using SWT with
Date: Tue, 25 Feb 2020 04:06:54 +0000
Message-ID: <30826.c590672944@nixpkgs.nixlore.dev>
In-Reply-To: <30826@nixpkgs.nixlore.dev>
References: <30826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30826#issuecomment-590672944
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the path for the current swt package:
```
$ java -Djava.library.path=$(nix-build --no-out-link "<nixpkgs>" -A swt)/lib/ -cp "target/openaudible-jar-with-dependencies.jar:$(nix-build --no-out-link "<nixpkgs>" -A swt)/jars/swt.jar" org.openaudible.desktop.Application
```
I'll close this, if this is still an issue please comment.
