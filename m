From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Server no longer starts up
Date: Fri, 28 Oct 2016 16:04:18 +0000
Message-ID: <19930.c256960405@nixpkgs.nixlore.dev>
In-Reply-To: <19930@nixpkgs.nixlore.dev>
References: <19930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19930#issuecomment-256960405
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that if it's either gdm or everything else, break gdm.
I just wanted to outline that some of the options are broken (mainly `display` and `tty` because it restricts the module to environments where only one instance of X is started, maybe also `verbose` and `logfile` at least on `lightdm`).

Right now the breakage won't affect channel users since the channels are blocked. I'm not sure if reverting will allow the channels to update and give channel users a broken gdm.
That said, feel free to revert the commit and I'll see if I can come up with a solution for gdm.
