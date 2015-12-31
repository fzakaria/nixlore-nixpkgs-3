From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: patch to stop hard coding SHELL
Date: Thu, 31 Dec 2015 11:49:29 +0000
Message-ID: <12047.c168181653@nixpkgs.nixlore.dev>
In-Reply-To: <12047@nixpkgs.nixlore.dev>
References: <12047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12047#issuecomment-168181653
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a little concerned because this patch changes the behavior of the script in a way that might break if `post-install` ever lacks an `+x` file permission ... but I suppose that's not likely to occur (within the context of NixOS). A slightly more defensive patch would probably replace the definition of `$SHELL` with one that actually refers to `bash` rather than `/bin/bash`.

Anyway, thank you very much for finding and fixing this issue!
