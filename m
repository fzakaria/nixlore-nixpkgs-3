From: "blogle" <blogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: redo setuptools bootstrapping
Date: Wed, 17 May 2017 15:56:35 +0000
Message-ID: <22210.c302136067@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210#issuecomment-302136067
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is https://github.com/ppwwyyxx/tensorpack

I started creating a nix expression when I noticed the reliance on a newer setuptools.

> On May 14, 2017, at 4:57 AM, Frederik Rietdijk <notifications@github.com> wrote:
>
> Which package is it that has a dependency on setuptools > 30? Our current version is 30.2.0.
> This doesn't need much work to get it in a workable state.
>
> The main issue is whether we want these wheels to be the main versions of our packages. We could instead choose to use these wheels to only bootstrap, and then replace each of these packages with a Nix-built one. That way we can also (more easily) apply certain fixes to the wheel package regarding determinism.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
