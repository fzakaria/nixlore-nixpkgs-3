From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.numpy: 2.5.5 -> 2.6.0
Date: Wed, 30 Dec 2026 11:38:11 +0000
Message-ID: <608874.c8219623812@nixpkgs.nixlore.dev>
In-Reply-To: <608874@nixpkgs.nixlore.dev>
References: <608874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608874#issuecomment-8219623812
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230113811.LAAE2-z_V4-vamMAVc5Ko3NSJrgTKx2rSnz0huN7Jw0@z>

Thanks for incorporating my PR into this update! The changes themselves look good to me, but they break `numba`, which currently requires NumPy `<2.6.0` and also enforces this constraint at import time: https://github.com/numba/numba/blob/0.68.0/numba/__init__.py#L42-L45
