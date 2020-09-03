From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 68: go-1.12.1: 1 advisory
Date: Thu, 03 Sep 2020 02:21:31 +0000
Message-ID: <61955.c686192969@nixpkgs.nixlore.dev>
In-Reply-To: <61955@nixpkgs.nixlore.dev>
References: <61955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61955#issuecomment-686192969
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2018-17075 is in [golang.org/x/net](https://pkg.go.dev/golang.org/x/net) that is part of the official project but outside of the standard library. Thus, we can not confirm if it is fixed or not by simply checking the version of Go itself; instead, we have to check if potentially affected packages compile with a version of the library containing https://github.com/golang/net/commit/aaf60122140d3fcf75376d319f0554393160eb50 or not.
Could current Nix handle such queries (with some external scripts)? Such a feature must be beneficial to track similar issues in Go packages.
