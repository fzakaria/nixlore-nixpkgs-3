From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphics-drawingcombinators doesn't build
Date: Tue, 20 Feb 2018 20:00:12 +0000
Message-ID: <34394.c367100820@nixpkgs.nixlore.dev>
In-Reply-To: <34394@nixpkgs.nixlore.dev>
References: <34394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34394#issuecomment-367100820
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graphics-drawingcombinators appears to be essentially abandoned upstream. It *builds* with

```
graphics-drawingcombinators = doJailbreak super.graphics-drawingcombinators;
```

... which we *could* add, but I think the right solution is to address [this issue](https://github.com/luqui/graphics-drawingcombinators/issues/15) and bump the OpenGL dependency.
