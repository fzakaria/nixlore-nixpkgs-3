From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to maintain a long-lived custom nixpkgs tree?
Date: Wed, 12 Jul 2017 12:02:02 +0000
Message-ID: <27312.c314748202@nixpkgs.nixlore.dev>
In-Reply-To: <27312@nixpkgs.nixlore.dev>
References: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312#issuecomment-314748202
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Thanks again for sharing your experience. Sounds like you have a model that works fine about 80% of the time and you are rolling up your sleeves and dealing with the other 20%.

I am not sure if it would work for me though. I would like to collaborate with other people on my downstream branch and if I am integrating other people's changes then I will expect more conflicts (because more changes) that are harder to resolve (because I'm not the one who made the original changes on either branch.)

I also think this would have blown up in my face a bit on my most recent attempt to contribute to nixpkgs. I have an ongoing effort to make Pharo 6 work well in nixpkgs (#26924) before that has landed somebody else is already making semi-related changes in the same part of the code base. I don't think I would be able to effectively handle situations like this without the git history.

Just now it seems like the best course of action for me would be to politely insist that my contributions are never rebased/squashed, because the history is a part of the work and it is important to me and anybody else who has already merged my branch, and if that is not acceptable then I could fall back to mostly just doing my own thing and only shipping things upstream once they are mature (which creates the risk of duplicated effort e.g. if somebody else also wants pharo 6 support and hacks that themself instead of finding and merging my branch.)
