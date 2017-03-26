From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird + enigmail fails decrypt/encrypt/sign message
Date: Sun, 26 Mar 2017 11:57:20 +0000
Message-ID: <22120.c289278429@nixpkgs.nixlore.dev>
In-Reply-To: <22120@nixpkgs.nixlore.dev>
References: <22120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22120#issuecomment-289278429
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed with the newer `gnupg` it gets started on demand as @lheckemann mentioned.
The issue seems to be that if the `gpg-agent` gets spawned in a non-X environment it doesn't know where to show the `pinentry` dialog.
Not starting the agent immediately after login and delaying it until its needed is usually sufficient since at that time X is likely running. I still get some issues if I login first on the console but I can workaround those.

In any case this seems more of a gnupg issue not specific to NixOS.
Thanks everyone and @jbgi for confirming.
