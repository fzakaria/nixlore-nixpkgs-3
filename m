From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 20:49:53 +0000
Message-ID: <65017.c512982035@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512982035
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before #63912, `iris` wasn't built by default. Currently, `iris` is in a usable state and only by 19.2 should be a viable replacement is what I've read they're aiming for. Personally I haven't experienced any major problems when I used `iris` in my daily life. The only problem I've actually encountered with `iris` is with `compton` which seems to be because of missing GLX extensions.

I'd probably expect `iris` to be built with `auto` on supported generations in the future when they finish it up. The way I've been overriding `mesa` was just copying over the drivers listed in the configuration summary of the build log and prepending `iris`.

Adding it to `hardware.opengl.extraPackages` seems to do the trick though it ends up adding more useless libraries to `/run/opengl-drivers` in my configuration. Is `hardware.opengl.s3tcSupport` needed anymore since it seems like it was incorporated into mesa? If not then setting `hardware.opengl.package = lib.mkDefault (mesa.override { }).drivers;` seems like the best solution in my eyes.

`/run/opengl-drivers` is created by tmpfiles so rebooting would fix the path. Restarting one of the `systemd-tmpfiles-*` might also do the trick?
