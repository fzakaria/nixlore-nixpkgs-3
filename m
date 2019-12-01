From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Sun, 01 Dec 2019 17:30:18 +0000
Message-ID: <51721.r324951796@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#pullrequestreview-324951796
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR needs at least following changes:
* [ ] get rid of the buildEnv because it is not composable
* [ ] split different extensions into separate derivations with different dependencies (maybe define some `buildGawkextlibExtension` to factor out the common parts)
* [ ] switch from using wrappers to a `setupHook` for each extension that would append "$out/lib" to the AWKLIBPATH. This is not a must, but, for packaging plugins, the hooks are generally preferred in nixpkgs over wrappers.
