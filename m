From: "mokulus" <mokulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: 6.0 -> 6.6
Date: Sun, 09 Feb 2020 16:08:43 +0000
Message-ID: <74184.c583862522@nixpkgs.nixlore.dev>
In-Reply-To: <74184@nixpkgs.nixlore.dev>
References: <74184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74184#issuecomment-583862522
X-GitHub-Login: mokulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has to be more work done on `doas`.

`doas` needs to be installed with uid set -- it should be done automatically, like with `sudo` or there should be a notice to use `security.wrappers`.

Makefile also tries to move some files to `/etc/pam.d/`, which fails. Without pam `doas` prints `Operation not permitted`. In `journalctl` you can then see:

`Feb 07 21:19:50 nixos doas[9339]: pam_warn(doas:auth): function=[pam_sm_authenticate] flags=0 service=[doas] terminal=[pts/2] user=[mat] ruser=[mat] rhost=[<unknown>]`

`Feb 07 21:19:50 nixos doas[9339]: failed auth for mat`

So this package needs: something similar to how `sudo` is installed - it should have [4755 perm](https://github.com/Duncaen/OpenDoas/blob/master/Makefile#L10) and should install [this file](https://github.com/Duncaen/OpenDoas/blob/master/pam.d__doas__linux) in `/etc/pam.d`. There should also be an option to configure `/etc/doas.conf` or a notice that you should use `environment.etc`
