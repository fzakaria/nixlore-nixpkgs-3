From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spidermonkey_140: enable strictDeps, structuredAttrs, use finalAttrs.version, add pkgConfigModules and test
Date: Fri, 01 Jan 2027 17:56:44 +0000
Message-ID: <608549.r6585121938@nixpkgs.nixlore.dev>
In-Reply-To: <608549@nixpkgs.nixlore.dev>
References: <608549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608549#pullrequestreview-6585121938
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not the package maintainer, but I last touched `spidermonkey_140`.

Changes LGTM. Cherry-picked on top of master, `spidermonkey_140.passthru.tests` pass on x86_64-linux, and `pkgsCross.ppc64-elfv1.spidermonkey_140` also works.

> I'm just not sure what the `+W` line means?

Shot in the dark without looking too deep: `strings` extracts ASCII-printable strings from the binary, `W` is 0x57, and the end of the `NT_GNU_BUILD_ID (unique build ID bitstring)` went from a non-ASCII 0xCC to 0x57. Maybe that's all it is?

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
