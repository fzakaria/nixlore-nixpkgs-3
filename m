From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover_5: 5.4.0 -> 5.4.3
Date: Tue, 20 Oct 2026 05:29:06 +0000
Message-ID: <556961.c6284113706@nixpkgs.nixlore.dev>
In-Reply-To: <556961@nixpkgs.nixlore.dev>
References: <556961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556961#issuecomment-6284113706
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020052906.e81wCudGE_6B2nK_2ymlxpu6kvujcKsoZyXVBN8s1Y8@z>

Plover 5.0.0 already requires the dependency `readme-renderer[md]`, i.e., `[ readme-renderer ] ++ readme-renderer.optional-dependencies.md`, and `readme-renderer.optional-dependencies` should include `comak`.

`python3Packages.comak` is not packaged yet.
Its source is at https://github.com/lmmx/comrak
Building it requires the maturin and cargo toolchains, which is available as hooks and vendor build helpers in Nixpkgs.

It is an existing issue. Not sure what surfaces it.
