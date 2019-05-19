From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackaudio: restrict aften dependency to Darwin
Date: Sun, 19 May 2019 02:34:34 +0000
Message-ID: <61670.c493721788@nixpkgs.nixlore.dev>
In-Reply-To: <61670@nixpkgs.nixlore.dev>
References: <61670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61670#issuecomment-493721788
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change in #60447 seemed to intentionally move aften from Darwin to common, but the jack configuration script only checks for it on Darwin.
> 
> ```python
>     if conf.env['IS_MACOSX']:
>         conf.check(lib='aften', uselib='AFTEN', define_name='AFTEN')
> ```
> 
> PR updated to move it back.

Right I looked at the same part of the configuration script.
