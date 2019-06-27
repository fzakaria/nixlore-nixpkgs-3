From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build Aarch64
Date: Thu, 27 Jun 2019 22:41:32 +0000
Message-ID: <63875.c506536893@nixpkgs.nixlore.dev>
In-Reply-To: <63875@nixpkgs.nixlore.dev>
References: <63875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63875#issuecomment-506536893
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing the option should be fine while for the darwin error, from what I'm reading it seems to originate from here [1]. If we don't want to change `-Dglx` for darwin then there should be a non-zero amount of gallium or dri drivers, `-Ddri-drivers= -Dgallium-drivers= -Dvulkan-drivers=` [2].
> 
> [1] https://gitlab.freedesktop.org/mesa/mesa/blob/19.1/meson.build#L315
> [2] https://hydra.nixos.org/build/95553754/log

That looks like a mesa issue. The whole point of the appledri is to have GLX without building opengl drivers. Otherwise you wouldn't be building anything at all[1]. For now it's probably okay for this to be broken, luckily not much macOS stuff uses it right now (it only makes sense if you are using XQuartz as well).

[1] https://gitlab.freedesktop.org/mesa/mesa/blob/19.1/src/glx/apple/RELEASE_NOTES

Issue filed at https://bugs.freedesktop.org/show_bug.cgi?id=111016
