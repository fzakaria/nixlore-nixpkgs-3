From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan: 1.1 -> 1.2
Date: Sun, 02 Feb 2020 08:44:38 +0000
Message-ID: <78746.c581112502@nixpkgs.nixlore.dev>
In-Reply-To: <78746@nixpkgs.nixlore.dev>
References: <78746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78746#issuecomment-581112502
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 package failed to build:
> libretro.atari800

```
libretro/libretro-core.c: In function 'retro_get_system_info':
libretro/libretro-core.c:575:36: error: expected ';' before 'GIT_VERSION'
  575 |    info->library_version  = "3.1.0" GIT_VERSION;
      |                                    ^~~~~~~~~~~~
      |                                    ;
```

Looks like unrelated breakage in libretro itself to me.
