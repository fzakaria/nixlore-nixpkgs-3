From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Tue, 19 Sep 2017 15:56:30 +0000
Message-ID: <29295.c330585928@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-330585928
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't do a breaking change now, and do it on 18.03 instead? To me, this looks just as unacceptable as doing a breaking change now. (Users are not guaranteed to notice the new options/functionality until a breaking change is made. Also, users can upgrade right from 17.03 to 18.03.)

Reasoning:
- I think it's more likely that users upgrade to every stable NixOS release than skip some.
- If users upgrade now, and read the release notes(?) they have 6 months to decide what to do with the manageGitoliteRc option.
- In 6 months we may even decide that leaving the manageGitoliteRc option default off is fine. For instance, users.mutableUsers still defaults to true. (I'm guessing it'll change in the future, but for now that too defaults to "same as before, impure".)

> Don't set manageGitoliteRc to true by default now, and do it on 18.03 instead, while keeping (now and in the future) the current "soft" (warning-only) reaction to conflict between user's .gitolite.rc and manageGitoliteRc=true? I don't see what good can be achieved this way.

No, I don't think that's a good idea.

Possible exception: if there was a way to differentiate between a config having the NixOS default AND explicitly setting the option to true/false in own config. I.e., if we could gently "push" users to make a choice. But I don't think that's possible.
