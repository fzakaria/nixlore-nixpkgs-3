From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt-unicode: Terminfo missing
Date: Tue, 24 Feb 2015 16:31:08 +0000
Message-ID: <4768.c75790453@nixpkgs.nixlore.dev>
In-Reply-To: <4768@nixpkgs.nixlore.dev>
References: <4768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4768#issuecomment-75790453
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this is a problem solely with the `rxvt_unicode_with-plugins` package, but urxvt starts with `TERM` defaulting to `rxvt-unicode-256color`.  That terminfo file is not installed into the user environment, although it is present in the store.

I believe that @bluescreen303 is correct and this terminfo file needs to be available in the user environment.  Right now I have to configure urxvt to set `TERM` to something other than its default, which shouldn't be necessary.
