From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: allow dollar parameters in lists
Date: Tue, 24 Oct 2017 17:24:20 +0000
Message-ID: <30612.c339067545@nixpkgs.nixlore.dev>
In-Reply-To: <30612@nixpkgs.nixlore.dev>
References: <30612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30612#issuecomment-339067545
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would vote for calling this a bugfix, since the inconsistency I described in #30521 is pretty clearly buggy IMO. Looking at the list of supported options, I don't actually think there are any list-of-string options that could reasonably want a literal dollar sign in them—networks and domain names can't contain them—so unless I'm missing something, someone would have to be doing some weird stuff if this broke their config.
