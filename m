From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use python3.pkgs.powerline in a Python environment
Date: Thu, 19 Oct 2017 13:01:29 +0000
Message-ID: <30555.c337900394@nixpkgs.nixlore.dev>
In-Reply-To: <30555@nixpkgs.nixlore.dev>
References: <30555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30555#issuecomment-337900394
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that mercurial (or bazaar) is a Python 2 application are added as buildInputs, and their dependencies are propagated, causing this issue. These packages should not be added as buildInputs; instead, the path to the executables should be hardcoded. 

See https://github.com/NixOS/nixpkgs/commit/5c11622348ecdc5c7ed9aad2b86b8733342f10c7.
The hardcoding will still need to be done.
