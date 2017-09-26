From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel iwlwifi stopped working with kernel 4.13
Date: Tue, 26 Sep 2017 13:58:51 +0000
Message-ID: <29806.c332206998@nixpkgs.nixlore.dev>
In-Reply-To: <29806@nixpkgs.nixlore.dev>
References: <29806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29806#issuecomment-332206998
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should've explained what to do, sorry. :)

Only these tho repos are needed:
 * https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/linux-firmware.git
 * https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git

These two shouldn't be needed to be built together, just linked togethe in one directory like we do with the `hardware.firmware` NixOS option. But at least for 17.09 we should install the contents of both repos with `firmwareLinuxNonfree` because that's what we've done before.

At some point we removed broken firmware but this was also removed upstream shortly after. So there should be no changes compared to the upstream repos.
