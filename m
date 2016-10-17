From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Mon, 17 Oct 2016 18:35:01 +0000
Message-ID: <19496.c254293785@nixpkgs.nixlore.dev>
In-Reply-To: <19496@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-254293785
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/19496/files#diff-017a38a631b06991d33857f7681874b3L71 config's `packageOverrides` is one-arg but `overridePackages` is already two-arg.

The only compatibility hazard is relying on `overridePackages` to purge any prior config / previous calls to `overridePackages`, which is much more niche.
