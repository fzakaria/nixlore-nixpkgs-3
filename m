From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: fix install on Darwin
Date: Tue, 17 Apr 2018 03:20:22 +0000
Message-ID: <39038.c381822379@nixpkgs.nixlore.dev>
In-Reply-To: <39038@nixpkgs.nixlore.dev>
References: <39038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39038#issuecomment-381822379
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! LLVM gold is only provided on Linux I think. LTO on Darwin is still broken anyway (#19098).

Note that the base for this should be "staging". I also want to cherry-pick 84088930985e6d8dd805661596690453d4ee3f03 (probably will create a PR) so please ping me after merging this.
