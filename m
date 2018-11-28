From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib is missing hardware floating support
Date: Wed, 28 Nov 2018 19:43:57 +0000
Message-ID: <51184.c442579188@nixpkgs.nixlore.dev>
In-Reply-To: <51184@nixpkgs.nixlore.dev>
References: <51184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51184#issuecomment-442579188
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On qmk_firmware it is especially difficult, because we will not know ahead of time whether it will need hard float. Some use it and some don't. But it's the same gcc target for both:

https://github.com/qmk/qmk_firmware/blob/239f02408e219567be060be7e65e92e888304ed0/tmk_core/arm_atsam.mk#L24

Otherwise I suppose we could get the gcc wrapper to just ignore ```-mfloat-abi=hard```? That would be a little bit unexpected but give us some compatibility with old arm-gcc-embedded stuff.
