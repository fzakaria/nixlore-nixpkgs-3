From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Technical Details section should be easier to fill out, more comprehensive, and usable in IRC
Date: Sun, 30 Jul 2017 08:50:29 +0000
Message-ID: <27758.c318887826@nixpkgs.nixlore.dev>
In-Reply-To: <27758@nixpkgs.nixlore.dev>
References: <27758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27758#issuecomment-318887826
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would indeed be convenient to be able to run a single command and get helpful info out. 

However, we have to be careful here since this will only be reliable when considering a 'standard' setup. If a user modifies say `NIX_PATH` somewhere, or uses `-I nixpkgs=...` then it will provide wrong information. Of course, beginners would likely not use these options right away, however, they may do so without realizing how it will affect e.g. the command to get the info out.

Therefore, I propose we:
- indeed create such a command to generate the info
- update the templates to say something like "run this command or provide yourself the following ... " in order to cover both cases.
