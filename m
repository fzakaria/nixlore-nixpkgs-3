From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [merged] dolphin-emu: 4.0.2 -> 5.0
Date: Sun, 03 Jul 2016 23:22:22 +0000
Message-ID: <16543.c230181694@nixpkgs.nixlore.dev>
In-Reply-To: <16543@nixpkgs.nixlore.dev>
References: <16543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16543#issuecomment-230181694
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there! Sorry for the late response. Been meaning to get more active again

There was a period where gcc 4.8 or 4.9 was the default and dolphin-emu needed gcc5, so gcc5 can safely be removed now, as this is just an artifact of the past.

As for git, it was put in for the nightly development builds because dolphin calls the git executable during configuration to get the revision hash. I'm sure it can safely be removed from this, I had forgotten to remove it in the first place when I copied the nightly development build nix script over to create this one. I'll update my NixOS install tonight and give this a test!
