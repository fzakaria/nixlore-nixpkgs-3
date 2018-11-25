From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (nixos-unstable)
Date: Sun, 25 Nov 2018 13:51:13 +0000
Message-ID: <50511.c441441887@nixpkgs.nixlore.dev>
In-Reply-To: <50511@nixpkgs.nixlore.dev>
References: <50511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50511#issuecomment-441441887
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Sorry for the delay, I was away from the Internet last week! I think unstable should go without the manual change, because the default will need to change before 19.03 anyway, and `unstable` users should be aware of this kind of things.

So I've pushed two new versions of this PR, for `unstable` with the change of default value and an error if `intl` is forced to true, and for `18.09` with no change of the default value and an error if `intl` is not forced to false.

This will likely break tests for 18.09, unfortunately… but I don't really see a better way forward, as silent breakage or leaving a security vulnerability are two important issues… I guess we'll have to fix tests once we notice they break, though I'm not sure how often tests are run for Darwin on 18.09.

TL;DR: I think this is good to go, and we'll have to handle the broken stuff when it becomes apparent.
