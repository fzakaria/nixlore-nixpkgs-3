From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Fri, 16 Mar 2018 13:36:53 +0000
Message-ID: <36842.c373715112@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373715112
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>:-1:  on this, for several reasons:
>
>* Duplicating the VM testing infrastructure in a crappy language (bash) that's significantly worse to maintain or write correct code in than Perl 

Bash is what we write simple build phases in. Is the plan to move the Nixpkgs builders to Perl?

>doesn't seem like a good idea to me. For example, I see functions for starting X, waiting for windows to appear, starting services, doing OCR, etc., all things already provided by our VM testing infrastructure and done in a pretty ad hoc way. E.g. doing `ighttpd -f lighttpd.conf &` and then waiting in an infinite loop for the server to become ready is worse than `systemctl start ighttpd`.

Except that the NixOS test requires actual systemd. I have debugged the NixOS Firefox test once, the overhead is multiple times larger than the runtime of the test itself. Qemu, systemd, all the NixOS units — it adds up to become annoying. Most packages are not covered by NixOS tests in any way, and they won't ever be covered by tests.

Also, do you want to say that we should never have automated sanity checks runnable on platforms — even Linux platforms — not fully supported by NixOS?

Also, NixOS tests are not really tests of a package in a minimal environment; if it passes but I have a problem on my system, I have to bisect the environment differences between two complicated setups, instead of just running the things from the test in a nix-shell.

>* Package tests should be kept close to the Nix expression for the package. I would expect the coreutils tests to live in pkgs/tools/misc/coreutils.

On which side should a test «Zathura opens XeLaTeX output correctly» live? On which side should a test «Psi can send a message to another Psi instance via Prosody server» live?
