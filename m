From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3
Date: Sun, 14 Apr 2019 12:14:47 +0000
Message-ID: <59431.c482961484@nixpkgs.nixlore.dev>
In-Reply-To: <59431@nixpkgs.nixlore.dev>
References: <59431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59431#issuecomment-482961484
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we can use `pytest_3`. But we'll also have to overhaul `WebOb`'s dependencies to prevent multiple versions of pytest in the closure.

Furthermore, would you mind getting rid of `buildInputs` in favor of `nativeBuildInputs` and `checkInputs`?
