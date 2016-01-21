From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Thu, 21 Jan 2016 22:50:47 +0000
Message-ID: <12516.c173740983@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-173740983
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I have experienced of sddm; I can say that it could be a good candidate. However, I think that maybe making the default display manager selection as of right now is a little pre-mature.
The current live cd offerings are console and kde based and the recommended display manager for kde 5 is sddm. There is no value in changing the kde 4 cd to use anything other than kdm because it just works™ (and there are other areas of nixpkgs which need attention. )
The question of what display manager to use will likely come up if a decision is made to transition to kde 5 by default. At the moment kde 5 looks good, however there are a few small creases still to iron out (such as the bluetooth widget.)

What really concerns me about sddm are bug reports such as https://github.com/sddm/sddm/issues/575 https://github.com/sddm/sddm/issues/551 and https://github.com/sddm/sddm/issues/537
the reports expose that sddm does not yet make enough proper checks when starting and does not error out properly when it falters.

So what I am trying to communicate is that I think it may be a bit too early to come to a decision about sddm as a default display manager because currently it would appear that features which would make it a robust enough default are yet to be added to the code base.
