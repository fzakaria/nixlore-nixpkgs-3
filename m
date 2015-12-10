From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Thu, 10 Dec 2015 16:32:14 +0000
Message-ID: <11557.c163679509@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163679509
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants to see actual data, these are the timestamps of an e-mail address first appearing in the git revision history: https://gist.github.com/anonymous/d042d141a32a3052c62c
According to this the file would have changed <30 lines during November this year.

@hrdinka

> Google has an issue cause of their firm policy not because of any law. Te problem is on their side and I don't see a need to obey any company policies.

Let's be more precise here. Google doesn't have any issues since at this point since (as far as I can tell) they don't care about nixos/nixpkgs and may or may not be happier happier if I were to contribute to some project they care more about. In any case, the one having the issues is me who wants to contribute in my own time and I'm trying my best to fulfill the terms to be a able to do so.

> Git tracks every ownership historically so that is our AUTHORS file.

I don't know if it does. It associates every commit with a freeform string and an arbitrary e-mail address neither of which can be changed or updated easily. I believe there is no guarantee for `.git` to be distributed along with the code, is there?

If fact, go ahead and download https://github.com/NixOS/nixpkgs/releases/tag/15.09 .

> Why should the details within .git/\* count less than a dedicated AUTHORS file.

I don't know. Are you aware of any legal precedent where .git was show to be sufficient? If you have, I might be able to use that to maybe get this whole name mentioning thing waived.

> I would create an AUTHORS file containing instructions on how to create the list with git commands. For packaged snapshots without the git repo I would let script generate the list and replace the AUTHORS file with it's output.

How would you handle exceptions? E.g. what if the guy named "=" (IIRC) wanted his real name to appear or someone else had a name change they wanted reflected or (like in my case) the author is an entity that is not the name that appears in the log?

> The signing stuff won't work. For example I am living in Austria and my states law prohibits the transfer of copyright and that is just one legal incompatibility, their will be much more in an international project (besides that this hole thing sounds pretty bad and frightens me).

Isn't this covered by @silverhook in the FLA section?

> What about a simple hint that code belongs to the one who wrote it and to look at the AUTHORS file to get an idea on how to find out who wrote a specific potion of code.

That's pretty much the proposal of this PR.
