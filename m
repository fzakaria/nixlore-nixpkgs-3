From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] gitlab fixes
Date: Sat, 03 Nov 2018 20:46:25 +0000
Message-ID: <49682.c435619547@nixpkgs.nixlore.dev>
In-Reply-To: <49682@nixpkgs.nixlore.dev>
References: <49682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49682#issuecomment-435619547
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb 
> Did anyone test that migrations are still working?

I instantiated a nixos container with nixops on nixos-18.09 before this merge, fast-forwarder nixpkgs to it, then deployed again. The unit was restarted, and ran the migrate task in the `ExecStartPre` phase, so it basically should work.

I only did test anything outside the scope of this PR, so 11.4.3 -> 11.4.4 only, no bumps from older versions.
