From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailutils: 2.2 -> 3.2
Date: Sun, 23 Jul 2017 21:18:42 +0000
Message-ID: <27595.c317282970@nixpkgs.nixlore.dev>
In-Reply-To: <27595@nixpkgs.nixlore.dev>
References: <27595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27595#issuecomment-317282970
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked that the tests pass even without internet. (However, they depend on the system state: I had to include a patch for the test that reads `/etc/group` and `/etc/passwd`.) Could you run `nix-build` with `-K --no-build-hook` and check the contents of `maidag/tests/testsuite.log` for some clues? (`maidag/tests/testsuite.dir/` will also have scripts to run individual failing tests.)
