From: "MDeltaX" <MDeltaX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Thu, 10 Oct 2019 12:39:36 +0000
Message-ID: <6860.c540553583@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-540553583
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant in 19.09 :/

Does anyone know the syntax for importing rate conversion plugins ("speexrate", "samplerate", etc.) directly inside "asound.conf", or if there's a method without hackery by now?

Btw, @gnidorah https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/jack.nix#L131-L134
seems to be affected by this, I'm using your workaround from here right now, together with `services.jack.alsa = false`.
