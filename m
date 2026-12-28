From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.modal: 1.6.2 -> 1.7.1
Date: Mon, 28 Dec 2026 00:08:52 +0000
Message-ID: <607750.r6524590246@nixpkgs.nixlore.dev>
In-Reply-To: <607750@nixpkgs.nixlore.dev>
References: <607750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607750#pullrequestreview-6524590246
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228000852.SKWB6CB384Zz44VRlY0_ElKOurx4CXK2pGuNUEx4i14@z>

(Reviewed with help from GPT-6.2 Sol)

Overall looking good, but with oauth configured, the packaged `modal app list` fails with “requires the 'oauth' extra.”, add `optional-dependencies.oauth`  to `python3Packages.modal` and include this extra by default in the `modal` top level package.
