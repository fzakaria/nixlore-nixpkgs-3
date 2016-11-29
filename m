From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustUnstable builds rustc twice
Date: Tue, 29 Nov 2016 01:13:17 +0000
Message-ID: <20692.c263446712@nixpkgs.nixlore.dev>
In-Reply-To: <20692@nixpkgs.nixlore.dev>
References: <20692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20692#issuecomment-263446712
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've created this PR: https://github.com/NixOS/nixpkgs/pull/20780

@the-kenny please review and merge

# rm notation
i like `rm -fvr src/test/run-pass/issue-36023.rs` over `rm -vr src/test/run-pass/issue-36023.rs || true` as it is more explicit. but in the end i just commited it because i didn't see your changes at first. either will do i suppose ;-)

# precompiled rustc nightly binary
also, when this PR is included i will commit this: https://github.com/nixcloud/nixpkgs/commit/d695f11c10162133b363741e3d117862a3280c38 afterwards since this is actually the nightly build we are interested in since it is fast, bypasses hydra and works for us.
