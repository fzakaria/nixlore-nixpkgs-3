From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Handbrake build on Darwin by turning off GUI support
Date: Sun, 01 Sep 2019 09:21:26 +0000
Message-ID: <63643.c526902096@nixpkgs.nixlore.dev>
In-Reply-To: <63643@nixpkgs.nixlore.dev>
References: <63643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63643#issuecomment-526902096
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see
> cp: cannot create regular file './internal_defaults.json': File exists

which does not seem related to this PR. It's probably some race in the build system, as on `aarch64.nixos.community` it was fixed by `--cores 1`.  Perhaps it will be better to disable parallel building?  It doesn't take too long.
