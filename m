From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Sun, 26 Apr 2020 17:28:20 +0000
Message-ID: <83904.r400528447@nixpkgs.nixlore.dev>
In-Reply-To: <83904@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#pullrequestreview-400528447
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good and I have tested it on my systems.

The only thing I noticed is that the comment on line 13 should probably be removed because this module doesn't have defaults anymore.

We really should backport this PR to 20.03 because without it sanoid is pretty broken. We can't backport it as is because it is a breaking change, but I think backporting just the null defaults should work.

Reviewed-by: lopsided98 <lopsided98@users.noreply.github.com>
