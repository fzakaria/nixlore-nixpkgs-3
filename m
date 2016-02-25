From: "kklas" <kklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Thu, 25 Feb 2016 20:03:19 +0000
Message-ID: <13447.c188955431@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-188955431
X-GitHub-Login: kklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `mdmon` follows the @ argv[0] convention, that's what `--offroot` is for. You can read about it [here](http://linux.die.net/man/8/mdmon). This man is for older version of mdmon and documentation for this flag was for some reason removed from manuals for newer versions, but it works when started from systemd. If I should remove this flag shutdown will hang for a few seconds as noted here https://github.com/neilbrown/mdadm/commit/8d1d32bb33da1bd08a398d26f364b84e69ac7b41

As for the other services, `mdadm-last-resort` was added in this commit https://github.com/neilbrown/mdadm/commit/169ffac7ad7748c8586fd1d68b7a417d71133140, and it's also called for in the udev rules I mentioned in the original post, so probably it's a good idea to add that but it can work without it. I currently have no way of testing it.
`grow-continue` https://github.com/neilbrown/mdadm/commit/5e76dce1acd906e8fc8af04973c3a129cdc77fd6, is to help with monitoring the reshape in the background. Also useful to have but not critical.
`mdmonitor` https://github.com/neilbrown/mdadm/commit/61c094715836e76b66d7a69adcb6769127b5b77d is for starting mdadm to report any events on arrays and send reports to stdout, email and such. Also not critical. Maybe make this has a place in `nixos/modules/services/monitoring` to be configured by the user in configuration.nix and such? `63-md-raid-arrays.rules` tries to start it.
