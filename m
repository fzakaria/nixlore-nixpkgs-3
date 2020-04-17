From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Fri, 17 Apr 2020 11:51:51 +0000
Message-ID: <83769.c615202702@nixpkgs.nixlore.dev>
In-Reply-To: <83769@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#issuecomment-615202702
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for taking an interest. What's your opinion on the way the `users.php` is created? If I understand correctly, this was previously read-only / part of the derivation? Was there some specific reason for this? Should we put a warning if `usersFile` is defined?

You mean users.auth.php (i.e. `usersFile` option)? It was actually not part of the derivation so that  1. credentials would not end up in nix store 2. it would be mutable (users could change their passwords).

Generally, I was trying to have as much options as I can immutable, with obvious ones mutable (https://github.com/NixOS/nixpkgs/pull/77830/files#r368233914 (resolved conversation) ).
