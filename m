From: "frio" <frio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firmwareLinuxNonfree 2019-07-17 breaks iwlwifi
Date: Sat, 29 Feb 2020 01:21:37 +0000
Message-ID: <66575.c592802475@nixpkgs.nixlore.dev>
In-Reply-To: <66575@nixpkgs.nixlore.dev>
References: <66575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66575#issuecomment-592802475
X-GitHub-Login: frio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same issue.  So far I've tried combinations of:

 - `hardware.enableRedistributableFirmware` (doesn't seem to make a difference)
 - kernel 4.19 (doesn't work), 5.4 (doesn't work), 5.5 (doesn't work), 5.6-rc2 (doesn't compile)
 - trying to backport iwlwifi patches to kernel's 5.4 and 5.5 (doesn't apply, the changes listed in the backported patch at https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/backport-iwlwifi.git/commit/?id=895fe853f8ad30d8ac8460c02cf2d2943360fda4 seem to have already been applied)

I'm at a bit of a loose end now, as 5.3 has been removed from `nixpkgs-unstable`, and doesn't appear to be available in 19.09.  I guess I'll have to dig some commits up and define a custom kernel to give it a go.  If I get that working I'll leave a comment for future googlers.
