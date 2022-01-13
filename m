From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: shrink output size / closure
Date: Thu, 13 Jan 2022 02:15:53 +0000
Message-ID: <43813.c1011681392@nixpkgs.nixlore.dev>
In-Reply-To: <43813@nixpkgs.nixlore.dev>
References: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813#issuecomment-1011681392
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure just keep getting bigger and bigger as we add more dependencies to satisfy bazel's toolchain autodiscovery. This is especially wasteful for people using https://github.com/tweag/rules_nixpkgs or other mechanisms to specify toolchains. It would be nice to have a different version of bazel that didn't have the toolchains, like a `bazelMinimal`.
