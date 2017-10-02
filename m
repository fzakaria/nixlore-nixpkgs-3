From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow cannot find libcusolver.so.8.0
Date: Mon, 02 Oct 2017 19:15:21 +0000
Message-ID: <29798.c333635837@nixpkgs.nixlore.dev>
In-Reply-To: <29798@nixpkgs.nixlore.dev>
References: <29798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29798#issuecomment-333635837
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp I simply "un-split" cudatoolkit this way (leaving cudnn untouched) without any collision issues:

```
unsplit_cudatoolkit = symlinkJoin
{
    name = "unsplit_cudatoolkit";
    paths = [ cudatoolkit.out
              cudatoolkit.lib
            ];
};
```

Granted, I'm using my own TF derivation rather than the one in Nixpkgs, but I don't think that should have an effect on collisions between cudatoolkit and cudnn. What exactly is going wrong on your end?
