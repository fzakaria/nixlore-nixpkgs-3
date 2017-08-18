From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvs: Distinguish between `extraBuildInputs` and `extraNativeBuildInputs`
Date: Fri, 18 Aug 2017 11:16:13 +0000
Message-ID: <28304.c323327489@nixpkgs.nixlore.dev>
In-Reply-To: <28304@nixpkgs.nixlore.dev>
References: <28304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28304#issuecomment-323327489
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So every `derivation` call & .drv file gets to repeat the same list of 10+ dependencies over and over again? And with that hack still being needed?

Reverted in 7320fa9d4581e634fec4db848d7a4d157a51303d. Please get proper reviews before changing semantics of core stuff like this and consider the evaluation performance impacts of changing `mkDerivation`.
