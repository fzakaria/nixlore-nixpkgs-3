From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Wed, 30 Dec 2026 16:31:14 +0000
Message-ID: <551321.c8227448468@nixpkgs.nixlore.dev>
In-Reply-To: <551321@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#issuecomment-8227448468
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this because I do not see a meaningful way to improve `retry` without some breakage. I had expected the breakage to be acceptable if all in-tree callers were updated and the release notes explained how to migrate other test scripts.
 
`retry` always makes another call after its timeout, and it does not tell the predicate how much time is left. I think both the behavior and the interface are wrong. I wanted to fix them first, because a `retry` that respects its deadline makes the Tesseract hang simpler to fix.

I will try to open a smaller PR solely for #302965.
