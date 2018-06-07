From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-install using other channels
Date: Thu, 07 Jun 2018 23:04:10 +0000
Message-ID: <35362.c395592865@nixpkgs.nixlore.dev>
In-Reply-To: <35362@nixpkgs.nixlore.dev>
References: <35362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35362#issuecomment-395592865
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The great thing about NixOS is that if you have a itch -something that just doesn't work right- you don't need anyone's permission to jump in and fix it. And if you get stuck you can always get help on the #nixos IRC channel on freenode.net.

That said, the installer is a critical component which luckily has a comprehensive [test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix) suite. Here's how I'd approach fixing this:

1. Make a copy of `nixos-install`
2. Neuter the copy so it prints out the commands it would run, but doesn't actually do anything. The commands of interest are those which use the `extraBuildFlags` array. The rest can go.
3. Troubleshoot and get the script to use the `extraBuildFlags` array; This is where the options are supposed to go.
4. Add a test (to the suite) which confirms options can be passed in.
5. Run the test suite; All tests other than the new one should pass because you're proving the current installer ignores the options.
6. Apply the fix to the real `nixos-install`.
7. Run the test suite; All tests should pass.
8. Submit pull request referencing this issue.

I won't be working on this issue because it's not my itch. But I'm willing to help with the testing.
