From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening luks devices fails when all have keyfiles set
Date: Tue, 10 Oct 2017 21:33:31 +0000
Message-ID: <29142.c335614961@nixpkgs.nixlore.dev>
In-Reply-To: <29142@nixpkgs.nixlore.dev>
References: <29142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29142#issuecomment-335614961
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `systemd.generator-packages = [ pkgs.systemd-cryptsetup-generator ];` and then manually added the file `/etc/crytptab` and now everything works.

I will try to rewrite the encrypted-filesystem module to use [`systemd-cryptsetup-generator`](https://www.freedesktop.org/software/systemd/man/systemd-cryptsetup-generator.html). With an `/etc/crypttab` for non root devices. I think it should even work for for encrypted rootfs if use the kernel 
 parameters are used.

@Moredread I think you have some more experience. Does this sound reasonable from your point of view?
