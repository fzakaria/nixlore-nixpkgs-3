From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Thu, 14 May 2020 23:59:57 +0000
Message-ID: <83630.c628947496@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-628947496
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks as though `darwin.cctools` (which is part of the darwin stdenv) has sprouted a dependency on `installShellFiles` at some point between this PR's creation and current master. This is why the PR suddenly requires a rebuild of the entire darwin world.
