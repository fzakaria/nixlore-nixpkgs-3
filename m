From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/release-combined: adds aarch64-linux as supported
Date: Thu, 20 Dec 2018 03:55:19 +0000
Message-ID: <52534.c448855971@nixpkgs.nixlore.dev>
In-Reply-To: <52534@nixpkgs.nixlore.dev>
References: <52534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52534#issuecomment-448855971
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely pleased with the use of `except` everywhere.

First, there is the `gnome3` test, which [already is described as x86_64-linux elsewhere](https://github.com/NixOS/nixpkgs/blob/9265c964a8a970286e6a4c2adcafc29cc83c253a/nixos/tests/all-tests.nix#L83). Not sure if anything can be done while still keeping the list strict.

Then, there are some tests that are not "anything except aarch64-linux", but better described as "only i686-linux and x86_64-linux". For the latter case, adding something like `x86LegacyBootable = [ "i686-linux" "x86_64-linux" ];` and a function `only` which would `lib.intersectLists` its parameter with the supported platforms may be an good solution. It would document the platforms better like `(only x86LegacyBootable nixos.tests.boot.biosCdrom)`
