From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: do not pass missing dirs to find
Date: Fri, 20 May 2016 10:06:41 +0000
Message-ID: <15405.c220567259@nixpkgs.nixlore.dev>
In-Reply-To: <15405@nixpkgs.nixlore.dev>
References: <15405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15405#issuecomment-220567259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These returns are bad, as the exit code of the last command is used which means failure. We need `return 0`.

```
Stripping (with flags -S) the file /nix/store/y2zcjk85rdfvcrbv06s73k9sn75adiw8-linux-config-4.4.10.
+++ stripAll -S
+++ local stripFlags=-S
+++ local _ls f stripOutput
+++ IFS=
+++ read -r -d '' f
+++ stopNest
+++ nestingLevel=1
+++ echo -en '\033[q'
+++ '[' -d /nix/store/y2zcjk85rdfvcrbv06s73k9sn75adiw8-linux-config-4.4.10 ']'
+++ return
+ exitHandler
+ exitCode=1
```
