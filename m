From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bash,texinfo: turn interactive versions into passthrus
Date: Mon, 06 Aug 2018 19:55:01 +0000
Message-ID: <44521.c410833016@nixpkgs.nixlore.dev>
In-Reply-To: <44521@nixpkgs.nixlore.dev>
References: <44521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44521#issuecomment-410833016
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes things way too complicated in my opinion. Putting overrides as passthru attrs just hides the problem, not fixes it. I want us to get to a point where we can do:

```
bashInteractive = bash;
texinfoInteractive = texinfo;
```

The bash/bashInteractive & texinfo/texinfoInteractive are just needed for bootstrapping. Besides that there is no reason we can't just make the default package the fully featured thing that everyone wants. Doing this without breaking stdenv is tricky but I think it can be done with overrides. You would just need to override each bash/texinfo instance listed in darwin/linux stdenv with ```.override { interactive = false; }```. If everything else is done correctly, I believe this would work. Need some time to actually implement it though.
