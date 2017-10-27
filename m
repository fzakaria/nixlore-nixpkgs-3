From: "dandedrick" <dandedrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perl i686 broken on staging
Date: Fri, 27 Oct 2017 13:40:12 +0000
Message-ID: <27745.c339974262@nixpkgs.nixlore.dev>
In-Reply-To: <27745@nixpkgs.nixlore.dev>
References: <27745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27745#issuecomment-339974262
X-GitHub-Login: dandedrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who might stumble across this looking for answers I thought I would share what I found here. This indeed was a parallel build issue with perl. I hit this issue and tracked it down to a missing dependency/race. I've submitted a patch to perl that should fix this issue here: https://rt.perl.org/Public/Bug/Display.html?id=132360

I wasn't actually doing anything with nixos but I thought I would bring some closure to this since it was the only case I could find of someone else running into this issue.
