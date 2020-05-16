From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Require encryption by default
Date: Sat, 16 May 2020 08:46:05 +0000
Message-ID: <87920.c629611167@nixpkgs.nixlore.dev>
In-Reply-To: <87920@nixpkgs.nixlore.dev>
References: <87920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87920#issuecomment-629611167
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only defaults that do not disappear when you specify the settings as `{}` is `umask`, `download-dir`, and `incomplete-dir`.

That is correct. I thought that all of them are unoverrideable because these settings specifically are those that their defaults have always bothered me.

> As for whether encryption should be set by default: This will only affect people who have not touched their settings option at all. It isn't what upstream has set as the default obviously, but at least I don't think it's a good default.

For as far as I know, Nixpkgs' policy regarding such dilemmas, is to go with upstream's original intentions. Perhaps you should write a PR upstream? I imagine that if you'll do that they'll be able to explain why isn't `encryption` set to `2` by default.

It's just that I imagine this might brake downloads for some people if they are connected to trackers or other clients which don't support encryption at all.
