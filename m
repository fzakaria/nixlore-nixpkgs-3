From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.vterm: fix dynamic library and autoloaders
Date: Fri, 01 May 2020 13:04:13 +0000
Message-ID: <71347.c622379611@nixpkgs.nixlore.dev>
In-Reply-To: <71347@nixpkgs.nixlore.dev>
References: <71347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71347#issuecomment-622379611
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else comes across this PR with the same issue I just had, you need to purge `.emacs.d/elpa/$ver/$branch/vterm-*` or else Spacemacs will still try to use its local vterm despite this fix.
