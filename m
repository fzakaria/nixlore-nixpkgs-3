From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add verifyCargoDeps option
Date: Fri, 27 Sep 2019 15:48:58 +0000
Message-ID: <67387.c535995179@nixpkgs.nixlore.dev>
In-Reply-To: <67387@nixpkgs.nixlore.dev>
References: <67387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67387#issuecomment-535995179
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you document the new flag in `./doc/languages-frameworks/rust.section.md` ?

There should be also a warning that this can potentially break the build when in cargo changes the lockfile format in future. For many users this won't be a big problem though. In nixpkgs we can coordinate such breakages when updating rustc. It will be only annoying when backporting updates...
