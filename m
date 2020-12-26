From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual has an insane number of dependencies
Date: Sat, 26 Dec 2020 19:41:05 +0000
Message-ID: <63513.c751389343@nixpkgs.nixlore.dev>
In-Reply-To: <63513@nixpkgs.nixlore.dev>
References: <63513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63513#issuecomment-751389343
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @edolstra is mostly concerned about the amount of *build*, not *runtime* dependencies. The original PR shows the `.drv`'s, not the runtime closure (which should be pretty much empty).

This was also brought up in https://github.com/NixOS/nixpkgs/pull/107444#discussion_r548764181. I don't see how https://github.com/NixOS/rfcs/pull/72 will solve this. Moving the manual to markdown will most likely keep pandoc in the build closure (if we want a manpage/html output), or some other tool that is used to convert this.

I think we should make a decision here, on what's acceptable or not.

My 2ct: Dropping the manual from the NixOS installation would be really sad.
