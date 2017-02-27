From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release(-lib).nix: optionally allow building unfree packages
Date: Mon, 27 Feb 2017 16:51:21 +0000
Message-ID: <23243.c282778284@nixpkgs.nixlore.dev>
In-Reply-To: <23243@nixpkgs.nixlore.dev>
References: <23243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23243#issuecomment-282778284
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point.

Should we go further? We could pass an arbitrary attrset, so that e.g. overlays can be specified too?

```
...
, nixpkgsArgs ? { config = { allowUnfree = false; inHydra = true; }; }
```
