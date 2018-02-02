From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: add the version component to terraform provider paths
Date: Fri, 02 Feb 2018 10:24:31 +0000
Message-ID: <34497.c362547451@nixpkgs.nixlore.dev>
In-Reply-To: <34497@nixpkgs.nixlore.dev>
References: <34497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34497#issuecomment-362547451
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the initial description of the PR, this might work then: https://github.com/siers/nixpkgs/commit/4ce469e74c0d13954ffd10d9fe282b39518e3d93.

1. I don't know any other way to change the output binary name, since `buildFlags` also get passed to non-`go build` commands, so I just `mv`ed it. 2. I also was a little prematurely worried that something else might try to look for the binary of the expected name and not find it, but one should probably wait for that to happen before getting worried.
