From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: do not run anything as root
Date: Tue, 12 Nov 2019 00:12:15 +0000
Message-ID: <56304.c552675436@nixpkgs.nixlore.dev>
In-Reply-To: <56304@nixpkgs.nixlore.dev>
References: <56304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56304#issuecomment-552675436
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use of `CAP_SETUID` would cause serious security problems in combination with `enablePerl` and `enablePHP`. Potential other problems as well.

I'm working on a set of PRs and intend to include this functionality before the `20.03` release.
