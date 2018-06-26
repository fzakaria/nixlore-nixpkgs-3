From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 16:19:37 +0000
Message-ID: <42609.c400374036@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400374036
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there's basically nothing in the official command-line tools that we don't provide in nixpkgs, so I'd be surprised if they were formally _necessary_ for this. Of course, Bazel is notorious for hardcoding paths to shit 😄

Your `xcbuild` fake `xcrun` might be our best bet here, assuming Bazel is a good-enough citizen to respect SDKs and the like, and isn't just hardcoding `/usr/bin/cc` and the like.
