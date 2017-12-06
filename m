From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startplasmacompositor broken on Wayland session, calls start_kdeinit_wrapper from wrong package
Date: Wed, 06 Dec 2017 23:49:01 +0000
Message-ID: <31686.c349813567@nixpkgs.nixlore.dev>
In-Reply-To: <31686@nixpkgs.nixlore.dev>
References: <31686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31686#issuecomment-349813567
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some inspection, I think this occurs because the plasma-workspace patch hasn't been updated to plasma 5.11.3 (or rather 5.11.4 now), so the `startplasma.cmake` file fails to patch. Thus, it ends up calling start_kdeinit_wrapper from the wrong directory. This can be fixed by regenerating the patch by [following the instructions](https://github.com/NixOS/nixpkgs/blob/b8abd97c3b19f172c21c9d4bb0a3357c89f3b587/pkgs/desktops/plasma-5/plasma-workspace/default.nix#L56-L66). I've tried this and it works, but not sure on the etiquette of submitting a pull request.

(Maybe in the long term this whole patch thing should be reworked? I'm not familiar with nix well enough to know a better way, so forgive me if this is wrong, but it feels like patching all these shell scripts and having them potentially break on update is a fragile way of doing things.)
