From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Sat, 11 Aug 2018 12:55:33 +0000
Message-ID: <34796.c412273370@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-412273370
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sent a PR implementing the first step of @flokli's plan from above:

https://github.com/NixOS/nixpkgs/pull/44896

This adds the Virtualbox PUEL as a license, and adds Virtualbox Oracle Extension Pack as a separate derivation.  As long as the end-user sets `allowUnfree = true`, they should be able to install the Oracle Extension Pack without any manual steps.  However, this will still require the end-user to compile VirtualBox from scratch.

Hopefully this can get merged in time for 18.09.  And then at some point in the next couple months someone will send a PR to VirtualBox (or just create a small patch for nixpkgs) that allows the Extension Pack to be installed without having to completely rebuild the VirtualBox derivation (as described above in detail by @flokli).
