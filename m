From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Fri, 26 Nov 2021 13:50:01 +0000
Message-ID: <24311.c979991908@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-979991908
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `GIT_ASKPASS=""` also seems to work, which may be the "correct" way of doing all this :) Setting that variable to an empty string should be much safer than setting/unsetting `SSH_ASKPASS`.

Personally I'll stick to un-setting `SSH_ASKPASS`, because I generally don't want a graphical askpass, but I still agree that the default for git should probably be to disable graphical askpass, since it's usually either used as a terminal application or through some porcelain in an editor that'll break if it's set to x11 (even if they shouldn't, it's probably worth raising an issue with magit that it should set the `GIT_ASKPASS` variable to empty as well). I believe defaulting to non-graphical will result in less headscratching, especially if this is exposed through an option.

@calvertvl would you accept a PR that sets `GIT_ASKPASS` to empty by default, and adds a `programs.git` option to enable graphical prompts?
