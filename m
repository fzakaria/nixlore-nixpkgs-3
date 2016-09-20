From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nilfs-utils: nilfs_cleanerd not started at boot
Date: Tue, 20 Sep 2016 19:40:23 +0000
Message-ID: <18302.c248410603@nixpkgs.nixlore.dev>
In-Reply-To: <18302@nixpkgs.nixlore.dev>
References: <18302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18302#issuecomment-248410603
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit embarrassing but I had not added nilfs-utils in the list of systemPackages in my configuration.nix. Apparently I could still use NILFS when only having the options boot.initrd.supportedFilesystems and boot.kernelModules set. The only drawback, as I noticed, was that the cleaner daemon was not started when the filesystem was mounted.
