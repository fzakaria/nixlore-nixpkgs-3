From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font looks different + really bad kerning
Date: Fri, 15 Jul 2016 10:53:47 +0000
Message-ID: <16978.c232921903@nixpkgs.nixlore.dev>
In-Reply-To: <16978@nixpkgs.nixlore.dev>
References: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-232921903
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A heuristic idea for this -- a function `isStatic :: Path -> Bool`:
- if path `/etc/foo` is a file, return True iff it's a symlink to `/etc/static/foo`. 
- if path is a directory, return True iff for all items in it `isStatic` is True. 

On any conflicts, if old path is static, it's safe to replace and/or delete stale. Otherwise make a backup and notify the user via a journal entry and console output.

What are the possible caveats? This would certainly be nice to implement. I can look into this if it seems a good idea, but I suspect corresponding code is in Perl, which I'm illiterate with. 

On July 15, 2016 1:25:53 PM GMT+03:00, "Bjørn Forsman" notifications@github.com wrote:

> Is this something we can fix in the NixOS module that sets up
> /etc/fonts, so that users upgrading from 16.03 to 16.09 won't hit this?
> 
> ---
> 
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-232917151

## 

Nikolay.
