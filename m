From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.11 -> 2.2.12
Date: Sun, 16 Dec 2018 01:36:44 +0000
Message-ID: <52266.c447610843@nixpkgs.nixlore.dev>
In-Reply-To: <52266@nixpkgs.nixlore.dev>
References: <52266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52266#issuecomment-447610843
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release does seem to include a security bugfix, so it's a good idea to backport:

> dirmngr: Avoid possible CSRF attacks via http redirects. A HTTP query will not anymore follow a 3xx redirect unless the Location header gives the same host. If the host is different only the host and port is taken from the Location header and the original path and query parts are kept.
