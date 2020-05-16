From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Sat, 16 May 2020 03:51:36 +0000
Message-ID: <84633.c629583324@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-629583324
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae There's also another solution for the last issue, though maybe a bit hacky, which would be to use `999` (or even a larger value) for `--days` when we detect that the list of domain names (and other things, such as the contact address) has changed, either by comparing the command line (stripped of the `validMinDays` flag, of course), or by reading the list of alternate names from the certificate file. This way we can keep using `renew` and allow `--reuse-key` but still be able to force a renewal. I don't know if that's better than your proposed solution.

I think that last issue is a serious one, as it breaks user expectations : I don't remember this happening with `simp_le`. I have a fixed version of the module on my servers, and I can submit a PR with these changes if it's accepted as a good way to do it.

`lego` is supposed to implement a combined renew/run command, which should make all of this easier, but I don't know when it will be done.
