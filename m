From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GOROOT missing bin/go
Date: Mon, 10 Oct 2016 06:40:32 +0000
Message-ID: <16387.c252545366@nixpkgs.nixlore.dev>
In-Reply-To: <16387@nixpkgs.nixlore.dev>
References: <16387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16387#issuecomment-252545366
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm GOROOT was always "$pwd/" and at e58b3517 this was added, effectively making GOROOT share/go . Can't say 'why' but it's been a convention since go 1.0.2.

```
+  # I'm not sure what go wants from its 'src', but the go installation manual
+  # describes an installation keeping the src.
+  preUnpack = ''
+    mkdir -p $out/share
+    cd $out/share
+  '';
```
