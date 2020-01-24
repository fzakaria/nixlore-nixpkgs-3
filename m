From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.azure-mgmt-storage: 7.0.0 -> 7.1.0
Date: Fri, 24 Jan 2020 01:27:02 +0000
Message-ID: <78301.c577954288@nixpkgs.nixlore.dev>
In-Reply-To: <78301@nixpkgs.nixlore.dev>
References: <78301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78301#issuecomment-577954288
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

be careful with entries like `'azure-mgmt-security==0.*'`, according to semver, versions <1.0 are "unstable" and  can generally do breaking changes between "minor" bumps. E.g. '0.3.0' -> '0.4.0' can break your program.

For those, I would do `'azure-mgmt-security==0.3.*'`.

The version bounds for the "stable" releases look fine though.
