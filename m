From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers break if you have password file on a non-root partition
Date: Sun, 12 Nov 2017 16:12:32 +0000
Message-ID: <4990.c343747854@nixpkgs.nixlore.dev>
In-Reply-To: <4990@nixpkgs.nixlore.dev>
References: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-343747854
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to implement tests for `users.mutableUsers` where one test would verify that `nixos-rebuild switch` removes undeclared users from `/etc/passwd`. Unfortunately the only test which currently supports `nixos-rebuild` is `installer.nix` test, which takes a lot of time (even individual partition-setup-specific test inside). Reusing parts of the installer test would be easiest, but the test would take a lot of time.

I've tried taking a standard test and making `nixos-rebuild switch` work there, but:
* `configuration.nix` is not present and I had to improvise one (not sure if it was correct or not)
* I couldn't figure out how to set up channels (e.g. I tried using the minimal installer channel) so that `nixos-rebuild` can build necessary packages

Any pointers on the best way to proceed? Which approach is best? If it is the extended standard test, what would be the setup you suggest?

Thanks
