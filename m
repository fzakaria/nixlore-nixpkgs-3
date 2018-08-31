From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Dont use obsolete platform aliases
Date: Fri, 31 Aug 2018 20:22:56 +0000
Message-ID: <45820.c417779348@nixpkgs.nixlore.dev>
In-Reply-To: <45820@nixpkgs.nixlore.dev>
References: <45820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45820#issuecomment-417779348
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But for the rest... I agree with this:

> It's a pity always having to add something like hostPlatform when you don't know/use/care about cross-compilation,

Thus I would prefer things in this order: `stdenv.isFoo` > `stdenv.system == "foo-bar"` > `stdenv.hostPlatform.system == "foo-bar"`.
