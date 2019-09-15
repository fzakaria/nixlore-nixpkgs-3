From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `services.redshift.provider` backwards-incompatibility
Date: Sun, 15 Sep 2019 16:42:13 +0000
Message-ID: <68852.c531580438@nixpkgs.nixlore.dev>
In-Reply-To: <68852@nixpkgs.nixlore.dev>
References: <68852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68852#issuecomment-531580438
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that adding legacy options `services.redshift.provider = "geoclue2"` to my config and doing:

```
$ git fetch pull/68852/head && git checkout FETCH_HEAD
$ sudo nixos-rebuild test -I nixpkgs=. --fast
```

works for me :+1:
