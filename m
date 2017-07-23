From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel is severely outdated
Date: Sun, 23 Jul 2017 21:11:34 +0000
Message-ID: <27502.c317282499@nixpkgs.nixlore.dev>
In-Reply-To: <27502@nixpkgs.nixlore.dev>
References: <27502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27502#issuecomment-317282499
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc @cleverca22 and me have looked into this a bit today. There is a recurring scenario of the test failing early (before the actual tests even start) with the message `"error: timed out waiting for the VM to connect"`. @cleverca22 was able to reproduce this error very rarely and was able to [narrow it down](https://gist.github.com/cleverca22/25b44f4f4c76aefe8a5e32fb60eaa226) to [this command](https://github.com/NixOS/nixpkgs/blob/26cf940da87e5f1059d90e7bcd63c22f819421b3/nixos/modules/virtualisation/qemu-vm.nix#L399) not terminating. @grahamc restarted the failing jobs and sure enough, almost all of them passed this time. Where previously about 10 failed with this error, now only 3 do. Restarting those would probably get them to pass too.

Unrelated, the keymap tests were occasionally failing, resulting in a `"1 out of 2 tests succeeded"` log. I tested this repeatedly locally and am now estimating the chance of it happening to be about 1 in 12, probably increasing with the machines current load. Restarting the keymap tests made all of them pass.
Edit: [This is associated with a 60 second timeout and "f" being the last key tested before that](https://github.com/NixOS/nixpkgs/blob/407acb80fc0890e62597e170cc00d9e873e37e34/nixos/tests/keymap.nix#L56-L58).

And lastly, we didn't look into this, the tests for ssdm and plasma5 are failing for some other reason.
