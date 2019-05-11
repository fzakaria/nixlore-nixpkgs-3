From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-lib: 0.2.2 -> 0.2.6.1
Date: Sat, 11 May 2019 22:09:41 +0000
Message-ID: <60978.c491547550@nixpkgs.nixlore.dev>
In-Reply-To: <60978@nixpkgs.nixlore.dev>
References: <60978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60978#issuecomment-491547550
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks `guile-cairo` :
```shell
2 package failed to build:
guile-cairo guile-gnome

4 package were build:
guile-lib guile-reader gwrap skribilo
```

guile-cairo only needs guile-lib for its tests so we could disable them but meh  :confused:
But given the (lack of) recent activity on guile-cairo's git repo I don't expect an update solving this.
