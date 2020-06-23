From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mailman refactor
Date: Tue, 23 Jun 2020 09:31:52 +0000
Message-ID: <86177.c648026171@nixpkgs.nixlore.dev>
In-Reply-To: <86177@nixpkgs.nixlore.dev>
References: <86177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86177#issuecomment-648026171
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I meant to comment.

I'm not sure such an mta option is a good idea, since a mail server setup that can actually deliver mails well takes a lot of extra parts that can't all be configured within a NixOS configuration. To quote the docs I wrote here:

> […] Note that this setup is not
> sufficient to deliver emails to most email providers nor to
> avoid spam -- a number of additional measures for authenticating
> incoming and outgoing mails, such as SPF, DMARC and DKIM are
> necessary, but outside the scope of the Mailman module. 

TLS is also a part of this, though here it's shown in the example config.

I don't think a module like mailman's should take responsibility for all those things, but at the same time taking responsibility for a small part of them suggests to users that it's "batteries included", which can result in frustrating experiences with it not working out of the box as one may expect if it has a "configure postfix for me" knob. That said, if we can somehow offer a good experience I'm all for adding such an option.

Re merging this: I figured that your suggestion to add an mta option isn't a blocker for merging this and can be done after the fact, essentially being a feature addition.
