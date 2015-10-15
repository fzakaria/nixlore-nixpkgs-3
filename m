From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr, /etc, etc. paths in Zotero
Date: Thu, 15 Oct 2015 14:37:22 +0000
Message-ID: <10355.c148406052@nixpkgs.nixlore.dev>
In-Reply-To: <10355@nixpkgs.nixlore.dev>
References: <10355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10355#issuecomment-148406052
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing the pdfinfo binary (`pdfinfo-Linux-i686`) with the following shell script seems to work:

```
#!/usr/bin/env bash
pdfinfo "$1" > "$2"
```
