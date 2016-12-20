From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: selenium-server-standalone install fails on OS X
Date: Tue, 20 Dec 2016 00:45:37 +0000
Message-ID: <17896.c268121582@nixpkgs.nixlore.dev>
In-Reply-To: <17896@nixpkgs.nixlore.dev>
References: <17896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17896#issuecomment-268121582
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to arise from this line: https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/development/tools/selenium/server/default.nix#L2 , which calls `chromedriver`. If you look at `chromedriver`'s source code, it says that it only builds for `x86-64` (https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/development/tools/selenium/chromedriver/default.nix#L7). We should change this package to currently only build for Linux systems.
