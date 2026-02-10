From: "Nick768" <Nick768@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use F2FS instead of ext4 in SD card images
Date: Tue, 10 Feb 2026 14:55:24 +0000
Message-ID: <42242.c3878214328@nixpkgs.nixlore.dev>
In-Reply-To: <42242@nixpkgs.nixlore.dev>
References: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242#issuecomment-3878214328
X-GitHub-Login: Nick768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinage404, I've tried your approach, but it didn't boot on my RPi 3... I compiled U-Boot using `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` in my hosts configuration.nix and adding ` --argstr system aarch64-linux` to my nix-build command.
The missing piece is, that U-Boot doesn't support booting from an F2FS partition. The workaround could be to use a vfat boot partition. I'm currently trying to do this in a very hacky way and do not yet know if I could make it boot. Also I think that you can't expand F2FS partitions in the traditional way. You would (for now) have to make it by hand *before* you mount the partition the first time
