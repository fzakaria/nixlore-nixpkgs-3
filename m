From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Tue, 05 Feb 2019 18:23:26 +0000
Message-ID: <54525.c460747757@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-460747757
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I sound grumpy or mad, but it's not my intention in the comment. Read the following in a neutral voice.

I may be out of line here (and definitely biased), but "similar to `wrapGAppsHook`" will mean that we're going to have to deal with the current assortment of failures in a less predictable fashion, just like #54278, where currently a bunch of mismatched gdk_pixbuf work, and a bunch fail.

Fixing the issues in the libraries directly would ensure no one has to remember to use that one hook on their software, and fixes the issue closer to the source, instead of papering over. The main issue being that *most of the time not adding the hook works fine*. There wouldn't be much of a developer experience (DX?) issue if it failed noisily in all circumstances when the hook is missing.

I have one concession to make to those wrappers: they require much less effort to maintain. Solving this particular issue at the root isn't really intrusive, and relatively self-contained, but I guess it's half part to good software and half part to luck.
