From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Tue, 19 Sep 2017 14:13:28 +0000
Message-ID: <29541.c330552703@nixpkgs.nixlore.dev>
In-Reply-To: <29541@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#issuecomment-330552703
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this should be mostly a smooth transition, but I'd still slightly prefer changing the default as a separate PR.

One reason is that I'm hoping to get this into 17.09 :innocent:, and I expect that will be much less likely if the version is changed as well.. since the switch will likely be a separate commit this is mostly a matter of timing, since vetting the switch on Darwin understandably requires a fair amount of testing.

Mostly I'm just thinking that fallout from switching might be its own set of problems separate from the proper packaging of LLVM 5 and so deserves its own PR as logically distinct.

On the other hand, switching the default is a good way to test that things work reasonably-ish,
and without that these packages have no in-tree users (other than the stdenv tests I suppose hehe).

Anyway, lots of words to say: shrug! My opinion on this is a bit fickle, LMK if folks have preferences on the matter :).
