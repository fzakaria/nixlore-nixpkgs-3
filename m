From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Tue, 19 May 2020 13:05:53 +0000
Message-ID: <88127.c630803772@nixpkgs.nixlore.dev>
In-Reply-To: <88127@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#issuecomment-630803772
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   So why not add that echo DATE command here is well?

Because it's too late. extraFetchHook runs after we have downloaded the file but before it gets committed to the store. During the patch phase, the files come from the store and the timestamp is now that of the unix epoch.

>   I'm not against this because I don't know what this is but it'd be nice to
>   have a comment above this.

Fair point, I'll add that in.
