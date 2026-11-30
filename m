From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Mon, 30 Nov 2026 10:06:54 +0000
Message-ID: <555734.c7275145518@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#issuecomment-7275145518
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130100654.-z8aPu07g_8OQrtHN2-WrY8ru6cc9RQGLSPri6mvR58@z>

> I think you can safely remove the entire `derivationArgs` since all it's doing is setting `strictDeps` here.

`buildEnv`'s `derivationArgs` argument is not only for `strictDeps`, but for all extra attributes to pass to `stdencNoCC.mkDerivation`.

For example, it could greatly simplify the TeX enciroment wrappers if someone would like to refactor out their current hacky implementation.
