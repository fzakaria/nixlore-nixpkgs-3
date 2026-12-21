From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove unused libgcrypt dependency
Date: Mon, 21 Dec 2026 22:27:24 +0000
Message-ID: <573710.r6449695898@nixpkgs.nixlore.dev>
In-Reply-To: <573710@nixpkgs.nixlore.dev>
References: <573710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573710#pullrequestreview-6449695898
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I dropped your commit 135fa7342cbe61bf85789b26fab3e6716cd83074 titled "_chromium: unvendor libxslt again, now that our libxslt is no longer vulnerable thanks to df8291e_", despite our prior conversation, because Google released another bunch of security fixes and `chromium` and `ungoogled-chromium` will stay on the vendored version of `libxslt` for the foreseeable future.

I also changed the base from `master` to `staging`, because I felt like this PR would fit well along #604796 and potentially #604264 (if you rebase). But also because hydra.nixos.org is struggling with `aarch64-linux` compute, especially given the lack of urgency. It also technically buys me more time to batch this together with some other `chromium` changes I may or may not finish in time.

Thanks!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
