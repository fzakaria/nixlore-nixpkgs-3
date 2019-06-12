From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 12 Jun 2019 14:51:00 +0000
Message-ID: <43795.c501309231@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-501309231
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note for other nixpkgs maintainers and people building new (Haskell) infrastructure (like @angerman):

(I had to make this PR https://github.com/nh2/static-haskell-nix/pull/26 to make that overriding possible, before there was a small bug where the `.override` attribute was thought to be a Haskell package.)

**By now I think it is bad practice to have special functions like `.override` in the same attrset as the Haskell packages, and that `nixpkgs` should move away from that practice in the future**, because all those special cases make transforming package sets hard.
