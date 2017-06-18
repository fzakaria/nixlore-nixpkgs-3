From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Enable HSTS when forceSSL is on
Date: Sun, 18 Jun 2017 12:43:10 +0000
Message-ID: <26681.r44720464@nixpkgs.nixlore.dev>
In-Reply-To: <26681@nixpkgs.nixlore.dev>
References: <26681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26681#pullrequestreview-44720464
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change is very dangerous. We thought about adding HSTS when we implemented `forceSSL` but did not because it could break websites and should therefore be a conscious user choice. Including `includeSubDomains` by default would also probably break other sites unexpectedly.

The only option I think is feasible to create a separate option to enable HSTS and maybe make `max-age` and `includeSubDomains` configurable.
