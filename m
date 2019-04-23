From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: socket unit restart logic
Date: Tue, 23 Apr 2019 17:19:51 +0000
Message-ID: <33661.c485895845@nixpkgs.nixlore.dev>
In-Reply-To: <33661@nixpkgs.nixlore.dev>
References: <33661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33661#issuecomment-485895845
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp if we are changing the activation logic anyway we should also make it testable. I have a pretty simple idea for how this could be done.

We just need to add an option to the activation script that tells it to dry-run and output what it would have done in some data format we can read from perl and then expand [nixos/tests/switch-test.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/switch-test.nix) with tests for the logic.
