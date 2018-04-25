From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab fails to start after 2682ba6 "update rubygems version" on 17.09
Date: Wed, 25 Apr 2018 22:18:19 +0000
Message-ID: <36306.c384451762@nixpkgs.nixlore.dev>
In-Reply-To: <36306@nixpkgs.nixlore.dev>
References: <36306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36306#issuecomment-384451762
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't simply downgrading gitlab but would have rather been downgrading rubygems, which was a security fix, so disabling gitlab was the only feasible option in time for the release.

I've just pushed a fix for gitlab to master, enabling it again with the help of @manveru and @Mic92.
I'll try to backport this to 18.03 as soon as I have time.

Since 17.09 is out of support in a few days I'll close this.
