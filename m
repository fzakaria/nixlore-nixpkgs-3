From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sat, 07 Apr 2018 18:07:17 +0000
Message-ID: <38483.c379488322@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379488322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major packages that are still broken include
- pytest-flake8 (https://github.com/tholo/pytest-flake8/issues/45)
- pytest-sugar (https://github.com/Frozenball/pytest-sugar/issues/134)
- pandas
- (not really major, but I'd personally prefer that not to be broken) vobject (broken due to dateutil bump, see https://github.com/eventable/vobject/pull/111) The applications using it (radicale, papis, khard, ...) could pin the dateutil version as a workaround.
- cython (as mentioned in #38439, I can't reproduce that failure)
