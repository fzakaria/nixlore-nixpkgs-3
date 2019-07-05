From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python wheels cannot be built to nix stores containing a minus
Date: Fri, 05 Jul 2019 12:17:36 +0000
Message-ID: <64340.c508740117@nixpkgs.nixlore.dev>
In-Reply-To: <64340@nixpkgs.nixlore.dev>
References: <64340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64340#issuecomment-508740117
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code path is encountered when installing a pre-built wheel. The motivation for purging everything before the dash is because we're only interested in the name of the wheel, and not the store path hash. 

Using the basename should be fine. Please open a PR.
