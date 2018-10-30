From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Tue, 30 Oct 2018 12:43:56 +0000
Message-ID: <44439.c434285785@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-434285785
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absent any reply from @Ericson2314 about whether `builtins.currentSystem` is correctly used here and given it can certainly be fixed after the fact if it is not, I added a TODO item, squashed and rebased on `master`.

I have tested that `nix-build . -A opensmtpd.meta.tests -A dovecot.meta.tests` correctly passes, as well as that the manual builds and displays correctly.

Given the absence of unresolved issues, I think this is ready to move forward :)
