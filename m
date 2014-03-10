From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/couchdb: fix stopping of service, by making it non-forking, a few other improvments
Date: Mon, 10 Mar 2014 12:49:37 +0000
Message-ID: <1911.c37178371@nixpkgs.nixlore.dev>
In-Reply-To: <1911@nixpkgs.nixlore.dev>
References: <1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37178371
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i understand now. But this still does not apply everywhere. It's
usually not the case that forked service is already listening(i might be
wrong in this statement). Another problem is with logs. If service is
forked and writes logs to stdout, well they won't be picked up by journal,
so non-forking is preffered in nixos.
On Mar 10, 2014 1:43 PM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> This problem should be rarely seen in practice, all couchdb clients should
> do some kind of retry. I do not see how forking solves this? Will systemd
> wait for pid?
> On Mar 10, 2014 1:23 PM, "Mathijs Kwik" notifications@github.com wrote:
> 
> > Without forking, you need to switch to a different way to notify "I'm
> > ready" to systemd.
> > Otherwise other units cannot easily depend on it, because couchdb will
> > take some time to start up and have its socket ready. Specifying dependsand
> > after will no longer be enough.
> > See explaination here NixOS/nixos#234https://github.com/NixOS/nixos/pull/234
> > 
> > ## 
> > 
> > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37176512
> > .
