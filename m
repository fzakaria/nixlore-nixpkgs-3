From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Tue, 27 Oct 2026 03:06:25 +0000
Message-ID: <525430.c6432732612@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#issuecomment-6432732612
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027030625.lBZDgNJwjY-BN4ZNKoZGILlLK3Ve-DBh73IIMZ6UK7o@z>

I dropped previous `disabledTests` implementation. It was wrong.

The new one shipped in the last two commands of this PR implements it with a custom loader developed with `claude-code`.
The loader implementation is quite straightforward.
`unittest` provides the loader customisation interface, the deselection logic is implemented locally.
Not sure if we like this approach.

Pinging @mweinelt @secufoe @Pandapip1 @Sigmanificient @wolfgangwalther
