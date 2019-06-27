From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build Aarch64
Date: Thu, 27 Jun 2019 21:48:21 +0000
Message-ID: <63875.c506524109@nixpkgs.nixlore.dev>
In-Reply-To: <63875@nixpkgs.nixlore.dev>
References: <63875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63875#issuecomment-506524109
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the option should be fine while for the darwin error, from what I'm reading it seems to originate from here [1]. If we don't want to change `-Dglx` for darwin then there should be a non-zero amount of gallium or dri drivers, `-Ddri-drivers= -Dgallium-drivers= -Dvulkan-drivers=` [2].

[1] https://gitlab.freedesktop.org/mesa/mesa/blob/19.1/meson.build#L315
[2] https://hydra.nixos.org/build/95553754/log
