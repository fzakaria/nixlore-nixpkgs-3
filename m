From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "phpfpm service: restructured pool configuration"
Date: Tue, 26 Jul 2016 22:48:20 +0000
Message-ID: <17285.c235429736@nixpkgs.nixlore.dev>
In-Reply-To: <17285@nixpkgs.nixlore.dev>
References: <17285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17285#issuecomment-235429736
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @zohl!

Thanks for the feedback.

I don't want to extract "listen" option from text strings either. If you look at this PR you see that I created a separate variable for the php socket, and use this variable when generating the poolConfigs text.

> So, I would like to check the following:
> 1) closing eyes on breaking changes, is the new structure of phpfpm service acceptable?

I'm not familiar with all the phpfpm options, but my first reaction to the new interface was something like "allright, the listen option is important, but it's not the _only_ thing I might want to have structured access to". I think this change is only the beginning of a series of patches adding more and more structured options to the phpfpm interface. In the end, why not have structured options for everything? The problem is the amount of work to keep the interface working and matching various php versions etc. It might be a maintenance nightmare.

So instead of enforcing _some_ structure on phpfpm, why not add the structure that is needed[1] outside of the phpfpm interface, and generate the text when needed (like this PR does)?

Another alternative is possibly to change the option type to untyped "attrset", to keep ourself from spending too much time on the phpfpm interface.

> 2) if yes, what is the right way to introduce the changes?

IMHO, the best way would be to introduce the new interface alongside the old one. Throw a warning in release N+1 when the old interface is used and remove the old interface in release N+2. A less good alternative is the current situation, where the interface is completely changed in a single commit.

[1] The needed structure varies from use case to use case.
