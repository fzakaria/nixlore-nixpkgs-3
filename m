From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Non-idempotent behaviour when overriding a package
Date: Wed, 13 Feb 2019 22:33:20 +0000
Message-ID: <44309.c463402991@nixpkgs.nixlore.dev>
In-Reply-To: <44309@nixpkgs.nixlore.dev>
References: <44309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44309#issuecomment-463402991
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like an upstream problem to me. Two possible solutions:
* file an upstream bug/PR so that they restart the daemon if versions don't match (preferred because non-NixOS users will also benefit) or
* file a nixpkgs PR that adds a teamviewer module which can restart the daemon as soon as the package is updated
