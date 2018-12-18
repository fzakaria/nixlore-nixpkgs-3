From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix cross-compilation
Date: Tue, 18 Dec 2018 17:45:29 +0000
Message-ID: <52481.c448307836@nixpkgs.nixlore.dev>
In-Reply-To: <52481@nixpkgs.nixlore.dev>
References: <52481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52481#issuecomment-448307836
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be tricky though because people might use `interpreter` in shebangs, in which case the host instead of the build python should be used. There should be a distinction between pythonForBuild and pythonForTarget interpreter. Also in this case it is not applicable because python is build within the same derivation, which would lead to infinite recursion.
