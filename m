From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install google-fonts: hash mismatch
Date: Mon, 14 Nov 2016 16:38:05 +0000
Message-ID: <20282.c260387373@nixpkgs.nixlore.dev>
In-Reply-To: <20282@nixpkgs.nixlore.dev>
References: <20282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20282#issuecomment-260387373
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there is nothing wrong with using a fixed-output derivation. In fact it revealed an actual problem, namely that the build was non-deterministic in a bad way: depending on directory order it would copy different TTF files.
