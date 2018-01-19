From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono{48,50,54}: Fix libgdiplus path in dll config map
Date: Fri, 19 Jan 2018 19:12:18 +0000
Message-ID: <34050.c359061364@nixpkgs.nixlore.dev>
In-Reply-To: <34050@nixpkgs.nixlore.dev>
References: <34050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34050#issuecomment-359061364
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing this! I would prefer if you generalized the former sed expression rather than introduce conditionals, maybe like this: `sed -e 's#[^"]*libgdiplus[^"]*"#${libgdiplus}/lib/libgdiplus.so#'`.
