From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 13:21:27 +0000
Message-ID: <82920.c616548910@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616548910
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding tests, I have no clue how to test anything more than that
> the services start and web application is reachable:(

Indeed, I don't think testing whether the webapp is reachable or not add
much value here. That being said, if my mental model around Jitsi is
correct (it might not be!), I understand that under the hood, it uses a
XMPP server as signaling server in charge of setting up a sip link
between two the computer and the media server.

I guess a good way to test this module would be to:

1. Testing the signaling setup by requesting a SIP setup using a XMPP
   client.
2. Using a SIP softphone to setup the connection using the previously
   fetched SIP parameters.

Maybe it would worth investigating jigasi
https://github.com/jitsi/jigasi. Accounding to its readme, it looks like
we could use it to implement point 1 defined above.

We could then use it to setup a softphone.

Again, I'm not a Jitsi expert, I'm not sure this is the right way to
go.

> Btw I'm also working on this on my spare time, if this doesn't belong
> to nixpkgs then please let me know sooner rather than later.

I feel like answering to this since my previous message was ending up
with "I'm not sure this should live in nixpkgs" before I edit that part
out.

I edited out that part for 3 main reasons:

1. You spent a lot of time working on this. I feel like this remark was
   unecessary rude. I'm sorry if I made you feel bad, this remark was
   out of place.
2. I wouldn't maintain this module as it is, that said, I won't use and.
   Furthermore, since you created this PR and are the de-facto
   maintainer, my opinion does not matter here.
3. I'm not a nixpkgs committer, I have no autority to make this call. On
   top of that there is no clear policies about what should be
   integrated in nixpkgs and whatnot.

I'll ping you and provide you with a new prosody config once my module gets
upstreamed (if it does at some point ;)).
