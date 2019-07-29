From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Mon, 29 Jul 2019 19:12:01 +0000
Message-ID: <63585.c516123886@nixpkgs.nixlore.dev>
In-Reply-To: <63585@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#issuecomment-516123886
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anything, I'm tending towards either "just take it from
> `PATH`" or "just take it from SSH client config" to quiet the
> arguments. I was reluctant to do either because the normal
> mechanism hardcodes a root-controlled purpose-named location, but
> as far as I can tell `ssh-keysign` doesn't really receive
> anything sensitive, certainly no more so than whoever controls
> `SSH_AUTH_SOCK`.

I think we should just take in from PATH, then.

> This doesn't actually make anything work on non-NixOS without
> user intervention either, but at least rids us of the
> `/run/wrappers` boogeyman. We can even {default,fall back} to the
> Nix store path as we do now and remain compatible with the
> running-as-root case without additional configuration, if anyone
> really wants to push that case.

I don't think this is worth worrying about.
