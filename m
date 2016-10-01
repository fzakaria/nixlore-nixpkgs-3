From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Sat, 01 Oct 2016 22:22:41 +0000
Message-ID: <18660.c250941226@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-250941226
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar This PR just adds a new function but doesn't use it anywhere yet, (unlike the old PR which changes overrideDerivation), so those benchmarks will just report the same thing both times. A blind search/replace doesn't seem like a good idea as the new `overrideAttrs` has slightly different semantics and will act differently in some cases, so I think using a few selected test cases would be best. Can you help me pick a few (important) packages that currently use `overrideDerivation` that I can bench after switching to `overrideAttrs`?
