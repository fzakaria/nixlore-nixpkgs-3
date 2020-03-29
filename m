From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Sun, 29 Mar 2020 16:42:28 +0000
Message-ID: <83241.c605664582@nixpkgs.nixlore.dev>
In-Reply-To: <83241@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#issuecomment-605664582
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One question to discuss: If the name is too long, should it be trimmed from the left or the right? Currently the function trims from the left, which would be better when names represent file names, where the left-most chars are the least specific. But trimming from the right would make more sense when it's a "${name}-${version}" like string, where the ${name} shouldn't be removed.
