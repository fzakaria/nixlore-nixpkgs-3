From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python scikitlearn: fails to build since openblas update
Date: Sat, 16 Jan 2016 12:41:18 +0000
Message-ID: <10983.c172201545@nixpkgs.nixlore.dev>
In-Reply-To: <10983@nixpkgs.nixlore.dev>
References: <10983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10983#issuecomment-172201545
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building scikitlearn with `openblasCompat` like done with numpy and scipy does not solve the issue. However, downgrading to openblas 0.2.14 does solve the issue. Furthermore, [scipy 0.17.0rc2](#12129) also builds with openblas 0.2.14 while it doesn't with 0.2.15.

@ttuegel 
Since upstream also tests against 0.2.14 (Travis) I propose we add openblas 0.2.14 and use it for numpy/scipy/scikitlearn. Shall I just make a copy of `default.nix` named `0.2.14.nix` or add a version parameter to openblas?

Note to self: scikitlearn 0.17 is incompatible with scipy 0.17 because of deprecated function `lena()`, therefore we need to keep scipy 0.16 as we were planning already anyway.
