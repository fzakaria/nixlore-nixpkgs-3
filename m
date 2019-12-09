From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slim: remove
Date: Mon, 09 Dec 2019 04:37:55 +0000
Message-ID: <73251.c563059286@nixpkgs.nixlore.dev>
In-Reply-To: <73251@nixpkgs.nixlore.dev>
References: <73251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73251#issuecomment-563059286
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. A perfectly happy user of slim here.

0) Let me remind you that slim is the only display manager that actually properly works (defined as "does not leak resources after you login and does not hand after you logout") for automatic logins, see https://github.com/NixOS/nixpkgs/pull/46396 and https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-419670755. So, I'd say removing it is unproductive.

As to your other arguments:

> Bottom line is unmaintained software just doesn't belong in nixpkgs, and if people rely on software that's unmaintained in nixpkgs we already have an issue.

1) Firstly, I disagree. IMHO, if it is not broken, nixpkgs should provide it. I (and you, and everyone else) use plenty on unmaintained software.

- If it just works you don't need to maintain it. E.g. Emacs minor modes that were written in 90's and still just work with zero changes.

- If it works for your inputs and it is not designed to take untrusted data it's nobody's business if it is not maintained. E.g. we keep old unmaintained versions of Firefox because some old plugins for offline use just won't ever be rewritten for the new plugin API Firefox adapted from Chromium.

2) You yourself mention in

> * https://logs.nix.samueldr.com/nixos-chat/2019-11-12#2776524; (and comments after and before)

that it is not actually unmaintaned since Gentoo guys maintain it in https://gitweb.gentoo.org/repo/gentoo.git/tree/x11-misc/slim/files.

What is the problem with just applying those patches, exactly? Are there any open issues about slim that can't be fixed by applying those patches?

(Also, I can't stop myself from mentioning that it works perfectly fine without Gentoo patches unless you use systemd, which is telling more about systemd than about slim. But I wasn't happy with https://github.com/NixOS/nixpkgs/pull/30890 and the argument there either. So, this line of reasoning should probably be classified as an ideological argument. So, whatever.)
