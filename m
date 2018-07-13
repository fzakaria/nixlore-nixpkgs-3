From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Fri, 13 Jul 2018 15:46:10 +0000
Message-ID: <42832.c404872599@nixpkgs.nixlore.dev>
In-Reply-To: <42832@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#issuecomment-404872599
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, I was hoping there would be a better way of templating the files.

https://github.com/NixOS/nixpkgs/pull/43479#issuecomment-404815957
> @uri-canva If you want, you can open a new pull request and I can review what parts need to be changed.

Can you review this pull request? Then I can update the code and open a new one based on it.

Note that there's so many files that need to be added because we need to define a toolchain to use on macOS, as Nix does not have the default one Bazel includes the definitions for. Linux hasn't had this issue yet because it does not build any embedded c/c++/objc binaries, but if they're ever added it will have the same issue.
