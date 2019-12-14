From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glusterfs >= 3.13 will be missing some installed files
Date: Sat, 14 Dec 2019 02:14:14 +0000
Message-ID: <33159.c565671637@nixpkgs.nixlore.dev>
In-Reply-To: <33159@nixpkgs.nixlore.dev>
References: <33159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33159#issuecomment-565671637
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're at 7.0 now, so this should be irrelevant, right?

Why would a newer version suggest irrelevance?

Unless there's any evidence that this was fixed, it was probably not fixed. New versions rarely result in problems going away by themselves; the default assumption should be that the bugs are still there.

The relevant Makefile still contains `metadata-cache`: https://github.com/gluster/glusterfs/blob/5ab835004371f2165d1c3f335aa0fd777c9f8c20/extras/Makefile.am#L56-L66

And I don't see anything in the nixpkgs package that handles that.
