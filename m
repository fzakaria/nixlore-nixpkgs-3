From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird segfaults on NixOS
Date: Wed, 31 Jul 2019 10:39:50 +0000
Message-ID: <65563.c516795822@nixpkgs.nixlore.dev>
In-Reply-To: <65563@nixpkgs.nixlore.dev>
References: <65563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65563#issuecomment-516795822
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why we should wait for 68 to release - the current version is a nightly ("daily"), so a beta should be more stable if anything.

I think `Daily` naming suffix is result of disabled official branding in  Thunderbird builds: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/mailreaders/thunderbird/default.nix#L18 
Real version is still ESR 60.8.0 as far as I can tell:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/mailreaders/thunderbird/default.nix#L27

I also tried to build current beta version of Thunberbird 690b1, but
1. There are some changes and new dependencies in upstream build which will require backport of build logic from Firefox
2. Some existing dependencies (`NSS` or `rust-cbinding` for example) require versions that are not yet packaged for NixOS. Maybe this is only for Thunderbird 69 and 68 uses older versions, didn't have a chance to check it yet.
