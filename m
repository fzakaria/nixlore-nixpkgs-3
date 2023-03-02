From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sane config dir saved in environment variable, requiring logout/login on switch
Date: Thu, 02 Mar 2023 10:26:43 +0000
Message-ID: <26727.c1451639316@nixpkgs.nixlore.dev>
In-Reply-To: <26727@nixpkgs.nixlore.dev>
References: <26727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26727#issuecomment-1451639316
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we should make every package that interacts with sane backends, look them up in `/etc/sane-libs`, and then we'd be able to remove the insane :drum: usage of `LD_LIBRARY_PATH`. I asked upstream whether an alternative solution is possible / available:

https://gitlab.com/sane-project/backends/-/issues/660
