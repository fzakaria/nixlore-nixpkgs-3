From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion3: groff -> mandoc & fix build
Date: Wed, 21 Sep 2016 00:36:05 +0000
Message-ID: <18746.c248477454@nixpkgs.nixlore.dev>
In-Reply-To: <18746@nixpkgs.nixlore.dev>
References: <18746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18746#issuecomment-248477454
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm This is my fault for wanting to get this merged and then opening an issue explaining everything. 

Here's the scenarios and possible end results I had in mind:
1. mandoc replaces groff in some packages; not the base system: The easiest and likeliest outcome. A change in groff or the systemd \ groff \ perl chain will still cause a lot of recompilation, but a lot less unless.
2. mandoc replaces groff in some packages and man-db; not the base system: This might or might not happen depending on upstream. A little better then no.1 since it actually removes man-db and Berkeley database. It should happen eventually but I don't like speculating on when upstream tarballs it.
3. mandoc replaces groff in some packages, man-db and the base system: Harder to pull off. Might necessitate two mandoc derivations or a separate to-man converter from the current docbooks.

I guess your frustration is with me not detailing no.3 properly. But it's really just summing up the parts: groff is 8.6mb that are doubled because of it's self dependency. Then you have 2mb for man-db and 4mb for the db database itself. So, roughly 7 times bigger closure\* give or take future expansions and maybe those extra tools?

Regardless, even ignoring all of that, just switching packages to mandoc now means each package has less build dependencies.

Again, sorry for not breaking it down sooner. I was just hoping the individual PRs could stand on their own merit as pulling smaller and fewer build dependencies right now.

[EDIT]\* closure delta... Obviously I'm not saying 7 times less total closure... :D
