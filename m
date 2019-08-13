From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Tue, 13 Aug 2019 09:20:43 +0000
Message-ID: <63553.c520758937@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#issuecomment-520758937
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not yet looked into the code of the patch, but I will try to look at it by the end of the weekend, feel free to remind me over irc if I forgot.

Multiple comments:
 - the proper wording is undefined, and `mkUndef`. `Unset` implies an imperative order of execution, which does not exist here. Instead, you define an empty value that take precedence or not over other values which are defined.
 - This has nothing to do with `mkOverride`, this provide a non-existing value which then can be combined with `mkOverride` and `mkIf`. `mkOVerrideUndef` is literally equivalent to `mkOverride … mkUndef`.
 - This used to exists and got removed, and we should investigate why before merging these changes.
