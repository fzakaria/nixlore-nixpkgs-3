From: "sylv-io" <sylv-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add fqdn to /etc/hosts
Date: Mon, 04 Nov 2019 11:36:59 +0000
Message-ID: <72077.c549316473@nixpkgs.nixlore.dev>
In-Reply-To: <72077@nixpkgs.nixlore.dev>
References: <72077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72077#issuecomment-549316473
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> feel free to cherry-pick my strict hostName change: [fc7a9b8](https://github.com/NixOS/nixpkgs/commit/fc7a9b82e30f819f4d08c33995002df1710bb28f)

Thx, I did cherry-pick this commit but I agree with @flokli.
Maybe it should be a warning first, until everyone adapted to the strict hostname annotation.

e.g.: networking.hostName = foo.bar.org; ->
`warning: networking.hostName as fqdn is deprecated and should be separated by host and domain name. Please use following entries instead:
networking.hostName=foo; networking.domain=bar.org;`
