From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move from GitHub long-term
Date: Sun, 24 Jun 2018 23:32:38 +0000
Message-ID: <41448.c399797813@nixpkgs.nixlore.dev>
In-Reply-To: <41448@nixpkgs.nixlore.dev>
References: <41448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-399797813
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have any member that sees all the teams inside NixOS org without being an owner? (I am almost sure I do not)

I've looked at the docs carefully and https://developer.github.com/v3/migrations/orgs/ claims

> The Migrations API is only available to authenticated organization owners.

So, the answer is "no" in ether case. =/ Makes little sense to me as the data is public, though.

Anyway. How do I know who are the owners or have access to the owner account? (I.e., whom should I annoy about this issue? I expected @edolstra to be an "Owner", but @edolstra's status says "Member", which makes sense from a security standpoint, I guess, but whom should I annoy about this then?)

Do I have to make a change.org petition to get any reaction on the issue? Please, notice me, senpais!

(In the worst case I can just crawl everything with some bash+curl/python+urllib/ruby+octokit.
E.g.
$ curl -D - https://api.github.com/repos/NixOS/nixpkgs/issues/1/comments
provides a bunch of useful data, but to get all the data I want to index I'd have to make a lot of calls and that would take quite a while with GitHub's rate limits of 60-5000 requests per hour, a bunch of different API endpoints (comments, events, reviews, reactions) and pagination. See https://developer.github.com/v3/. Getting a dump with all that data in a single go would be much better, IMHO.)
