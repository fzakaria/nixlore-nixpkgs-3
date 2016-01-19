From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 18:50:55 +0000
Message-ID: <12481.c172949452@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172949452
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra we made pretty much all the points on that topic that can be made in the other ticket (#12474). In short, NixOS isn't the only platform nixpkgs must run on, and we should commit to a UNIX `/usr/bin/env`, not a `coreutils` one. We can expect that from other platforms, but e.g., Mac OS doesn't have a GNU `/usr/bin/env` and never will. Furthermore, given that 95% of what we package is designed to work on general UNIX platforms, almost nobody else ever assumes they get anything more than a standard `env` in their shebangs.
