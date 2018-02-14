From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Wed, 14 Feb 2018 11:37:21 +0000
Message-ID: <34387.c365577230@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-365577230
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed `sage-8.1` from `nixpkgs-unstable` :tada: 

The download was only 309M, so I guess it compresses pretty well. 1 minute download vs. 3hr build is definitely a big win.

Unpacked its ~1.7G. Most of that really *is* binaries and other build results. Some of it is still documentation (of individual packages), I guess the build doesn't perfectly adhere to the settings.

Building the docs individually is possible. I thought about doing that and having `sage` only create a wrapper that sets the appropriate environment variables to connect docs and binaries. But that requires more time, so for now setting `buildDocs = true` requires a full rebuild. Maybe I'll change that in the future or maybe somebody else will.

I think @teto is looking into using at least the native `singular` package (#34724).
