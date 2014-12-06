From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Useless error message in nix-build
Date: Sat, 06 Dec 2014 14:40:23 +0000
Message-ID: <5240.c65899012@nixpkgs.nixlore.dev>
In-Reply-To: <5240@nixpkgs.nixlore.dev>
References: <5240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5240#issuecomment-65899012
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon, I discussed your choice of the word "useless" to provide you with a subtle clue that your message comes across as inappropriately emotional and over the top. Your communication style makes you appear like a hot-headed teenager who got super angry because he spent an hour trying to run `nix-build` and who's now venting this frustration on the bug tracker because he's lacking in other, more mature anger management strategies. That is probably not the image you want to convey if you're trying to make serious suggestions about Nix's architecture.

Now, `nix-build` has a flag `--out-link / -o outlink` that controls the path of the symlink that's created once the build is finished. By default, that path is `result`, i.e. it''s created in the current directory. For many reasons, we don't want users to create files in the Nix store. That directory hierarchy is supposed to be under the control of Nix -- and we usually mount the store read-only to guarantee that other programs and/or people don't mess with it. So, when you run `nix-build`  in the Nix store and don't provide an alternative output path via `-o`, then you'll get an error message (that's quite clear and helpful, IMHO).

If you want the symlink to be created in /tmp, then running `nix-build -o /tmp/result ...` is the way to achieve that. You can maybe write a wrapper script or an alias that does this automatically?
