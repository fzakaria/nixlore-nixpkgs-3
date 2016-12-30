From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: replace input 'isPy35' with 'pythonOlder'
Date: Fri, 30 Dec 2016 11:27:19 +0000
Message-ID: <21461.c269761186@nixpkgs.nixlore.dev>
In-Reply-To: <21461@nixpkgs.nixlore.dev>
References: <21461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21461#issuecomment-269761186
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should go in.

Furthermore, either the expression should not be in `pkgs/applications/misc/urlscan/default.nix` or, it should not be called from `python-packages.nix`. Is this an application, is it a library, or is it both? If I am correct this is an application, and not a library, in which case it should be called from `all-packages.nix` and not `python-packages.nix` as the latter is for libraries.
