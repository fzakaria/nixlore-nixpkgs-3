From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: build aarch64-linux
Date: Wed, 08 Mar 2017 15:22:36 +0000
Message-ID: <23638.c285070424@nixpkgs.nixlore.dev>
In-Reply-To: <23638@nixpkgs.nixlore.dev>
References: <23638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23638#issuecomment-285070424
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it's giving eval errors apparently for all aarch64 jobs:
```
in job ‘icecast.aarch64-linux’:
evaluation aborted with the following error message: ‘unsupported system type: aarch64-linux’
...
```
https://hydra.nixos.org/jobset/nixpkgs/trunk/#tabs-errors

This is odd because the patchelf jobset evaluated fine with an aarch64 job: http://hydra.nixos.org/build/49825197
