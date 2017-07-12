From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miso: init at 0.2.0.0
Date: Wed, 12 Jul 2017 15:23:13 +0000
Message-ID: <27322.r49525610@nixpkgs.nixlore.dev>
In-Reply-To: <27322@nixpkgs.nixlore.dev>
References: <27322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27322#pullrequestreview-49525610
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMHO, it  would be much better to augment the existing expression of `miso` with the missing settings, i.e. via `overrideCabal`. Replacing the whole expression feels like overkill, particularly the override of the `src` field, which means that this override effectively prevents any version updates on Hackage from making it into the package set.

Also, please add a comment to the code that explains why this override is necessary in the first place.
