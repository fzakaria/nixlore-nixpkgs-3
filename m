From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add pkgsCross & pkgsLocal
Date: Tue, 03 Jul 2018 15:30:27 +0000
Message-ID: <42874.c402198169@nixpkgs.nixlore.dev>
In-Reply-To: <42874@nixpkgs.nixlore.dev>
References: <42874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42874#issuecomment-402198169
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg That's fine. I guess my fear is people that try to pull the cross tools out from this `pkgsCross.xxx.buildPackages` to build a cross-compiled executable or binary, when you should package the library normally, and then pull it itself out of `pkgsCross.xxx`. Put differently, if a package consists of components for different architectures, it's highly advantageous to build those in separate derivations.
