From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 2.2.5.1 -> 2.2.6
Date: Thu, 25 May 2017 10:27:37 +0000
Message-ID: <26084.c303977793@nixpkgs.nixlore.dev>
In-Reply-To: <26084@nixpkgs.nixlore.dev>
References: <26084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26084#issuecomment-303977793
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure exactly what your workflow is like, but I will recommend this (assuming your have the channels remote):

``` shell
git checkout -b pr_26084 channels/nixos-unstable
git cherry-pick 6b69a6e34f43ce3e0b5d55a9b92fb27cf58002ac
nox-review wip --against 65477dcd34 # the last commit on nixos-unstable
```

Hope this helps!
