From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Fri, 17 Apr 2020 14:39:40 +0000
Message-ID: <79115.c615281948@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-615281948
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox from older checkout may stop working on newer machines. I've experienced it at least once, due to some GLIBC mismatch. Which is understandable, even if we fix reproducibility issues, we don't backport those to older releases, so older releases still have impurities. Or just glibc fails to provide backward compatibility.

Given I'm a user of ESR 52 + Icedtea (previously + Oracle JRE, but luckily Icedtea has matured to cover my usecase), I'd like to have this as a prebuilt setup. I'm fine if this will be `firefox-esr-52-bin`.
