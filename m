From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Tue, 10 Nov 2026 23:49:29 +0000
Message-ID: <581268.c6782547832@nixpkgs.nixlore.dev>
In-Reply-To: <581268@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#issuecomment-6782547832
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110234929.DlnyzRId5Hydql6j9UO769KbzG2U83wshkuiQOxt7ng@z>

That flag was the missing piece, thanks. My two-test skip list was hopeless anyway: I pulled the log from your review run and `aarch64-darwin` actually fails 31 tests in 29 packages, all with the same `listen tcp6 [::1]:0: bind: operation not permitted` from `httptest.NewServer`. No amount of `-skip` names was going to cover that.

So `3970d75de5d9` drops the Darwin skips entirely and sets `__darwinAllowLocalNetworking = true` instead. `stdenv` went with them since nothing else used it. The six indexer tests stay skipped on every platform, since the flag grants loopback but not a resolver, and those fail on a real DNS lookup (upstream's SSRF guard).

Evaluated `__darwinAllowLocalNetworking` is `true` for `aarch64-darwin` and the `-skip` regex is now byte-identical on both platforms. Linux is unchanged: `nixpkgs-vet` `Validated successfully`, `nixpkgs-review rev 3970d75de5d9` builds `bindery`, and the output path is the same `c7bnwyfg02vpwqqw6bar9m0d33h0dc92` your runner had cached. I still have no Darwin builder, so the flag itself is only confirmed by a Darwin run.

Would you mind re-triggering the review bot when you get a chance?
