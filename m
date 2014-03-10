From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/couchdb: fix stopping of service, by making it non-forking, a few other improvments
Date: Mon, 10 Mar 2014 16:55:18 +0000
Message-ID: <1911.c37205547@nixpkgs.nixlore.dev>
In-Reply-To: <1911@nixpkgs.nixlore.dev>
References: <1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37205547
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok  i will switch to forking, i found syslog patch, so it should work.
Thanks for explaining ploblems with simple services. I will also rewrite
some of other nixos modules i made.
On Mar 10, 2014 5:08 PM, "Mathijs Kwik" notifications@github.com wrote:

> Forking does usually indicate "ready", but if an application wants to be
> more specific it can communicate this fact through dbus or systemd_notify.
> 
> An even nicer option is for systemd to create the listening socket and
> hand it over to couchdb once it's ready. Any early connections will be
> held/buffered until the application itself takes over.
> Of course the daemon itself needs to support this, but it's usually not
> too hard to add.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37199851
> .
