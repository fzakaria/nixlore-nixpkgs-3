From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test all nix expressions where applicable
Date: Fri, 14 Sep 2018 07:09:23 +0000
Message-ID: <46632.c421253177@nixpkgs.nixlore.dev>
In-Reply-To: <46632@nixpkgs.nixlore.dev>
References: <46632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46632#issuecomment-421253177
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>While the system we have right now is good for contributing, I think each new nix expression should have a test in `nixos/tests` written along with it in each new PR.

NixOS tests for simple things are currently very frustrating to debug, because the overhead of an empty NixOS test is larger than the runtime of a non-NixOS-test LibreOffice functional test.

And naive approaches to non-NixOS-based tests got rejected because launching DBus and X requires a minor duplication of functionality (and so it was rejected).

Installed tests shipped with packages come pre-debugged (hopefully), so it should be less of a problem there. Of course, some might depend on network access, but that should be easy to detect and block the coresponding tests.

So if you want to see more NixOS tests, your best bet probably includes something about a NixOS profile with minimal boot time. Maybe even with some code to boot it in a Nix build sandbox (used as a container).
