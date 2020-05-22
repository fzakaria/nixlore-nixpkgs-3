From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: python-2.7.18: 4 advisories
Date: Fri, 22 May 2020 23:29:57 +0000
Message-ID: <88384.c632942976@nixpkgs.nixlore.dev>
In-Reply-To: <88384@nixpkgs.nixlore.dev>
References: <88384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88384#issuecomment-632942976
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick grep shows only a few hundred direct references to `python2` in the tree, so I imagine most of indirect ones go via the default [`python = python2` alias](https://github.com/NixOS/nixpkgs/blob/062cd3e87c31328e0d65ebd87e591cc875aba524/pkgs/top-level/all-packages.nix#L9611). Maybe the first goal should be to change that alias, remove it, or deprecate it with a warning?
