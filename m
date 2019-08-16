From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build
Date: Fri, 16 Aug 2019 08:08:19 +0000
Message-ID: <66670.c521925642@nixpkgs.nixlore.dev>
In-Reply-To: <66670@nixpkgs.nixlore.dev>
References: <66670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66670#issuecomment-521925642
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm referencing the fact that the base rstudio package has an rstudio executable, which can't be ran:

```
$ realpath ./result
/nix/store/0vsrmdk0x8b9q51bqw0imn18mp2v90hd-RStudio-1.2.1335
[01:06:46] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ ls ./result/bin/
diagnostics  postback  r-ldpath  rpostback  rsession  rstudio  rstudio-backtrace.sh
[01:06:55] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ ./result/bin/rstudio
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
