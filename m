From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Salus
Date: Fri, 03 Apr 2020 19:11:08 +0000
Message-ID: <84132.c608611426@nixpkgs.nixlore.dev>
In-Reply-To: <84132@nixpkgs.nixlore.dev>
References: <84132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84132#issuecomment-608611426
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kdauler The Homepage URL you gave does not work.
The tool itself seems to be distributed as a docker container that may be [customised](https://github.com/coinbase/salus/blob/master/docs/custom_salus.md), if your project requires this.

A minimal package for Salus would thus just ensure that docker is available and provide a convenience script to transform
```
please-scan-my-stuff-with-salus ${REPO}
```
to 
```
docker run --rm -t -v ${REPO}:/home/repo coinbase/salus
```
TBH, I don't see a point in packaging this.
