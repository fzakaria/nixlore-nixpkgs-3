From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add corresponding llvm to ghc's PATH
Date: Sun, 08 Mar 2015 09:41:59 +0000
Message-ID: <6707.c77741082@nixpkgs.nixlore.dev>
In-Reply-To: <6707@nixpkgs.nixlore.dev>
References: <6707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6707#issuecomment-77741082
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, it's quite feasible to add a flag to the `ghcWithPackages` derivation that allows users to include `llvm` into the generated environment if they want. We cannot depend on `llvm` unconditionally, though, because the derivation is too large to include it for everyone, even if they don't use it.
