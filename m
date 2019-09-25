From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing teamspeak not working because of license agreement showing up
Date: Wed, 25 Sep 2019 19:14:10 +0000
Message-ID: <69415.c535169872@nixpkgs.nixlore.dev>
In-Reply-To: <69415@nixpkgs.nixlore.dev>
References: <69415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69415#issuecomment-535169872
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this.

Seem like the sandbox changed lately and the `less` command doesn't get the `q` from `echo -e 'q\ny' | sh -xe $src`.

I will submit a PR with a fix.
