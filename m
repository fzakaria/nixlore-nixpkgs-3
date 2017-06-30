From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualenvwrapper hurts the $PATH
Date: Fri, 30 Jun 2017 21:11:11 +0000
Message-ID: <26982.c312373888@nixpkgs.nixlore.dev>
In-Reply-To: <26982@nixpkgs.nixlore.dev>
References: <26982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26982#issuecomment-312373888
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mickk-on-cpp The semantics you want cannot work in general, which is why it's not done like that. Consider that the python you are running did something at run-time to inspect the PATH to find gcc and crash if it was different from the build time version of gcc (which is possible in general).

As such, what you want to do requires knowledge about the specific operating conditions and environment, which presumably you have in this particular case. To fix this, one could introduce a script to selectively override certain entries on the PATH. Such a feature would be useful to have, but I wouldn't mind if such a feature didn't exist in nixpkgs.

I think the best way forward is for @mickk-on-cpp to implement whatever he wants privately and then reports back in a year or so to share what is working great for him and then open a PR with the changes. 

So, my recommendation would be to close this ticket as WONTFIX, because it's questionable whether it's in scope of the nixpkgs project and it's not actionable.
