From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add piwik package and service
Date: Tue, 23 May 2017 13:57:24 +0000
Message-ID: <25266.c303406265@nixpkgs.nixlore.dev>
In-Reply-To: <25266@nixpkgs.nixlore.dev>
References: <25266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25266#issuecomment-303406265
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as using a subdomain makes it necessary to update DNS config

Not if you use wildcard DNS records for your hostname. 😉 But I agree that there are many possibilities how someone would like /need their nginx vhost to be configured and thought about using vhost-options.nix as well. The problem was that I have no idea whether or how such a merge with what I specify as default vhost options for piwik can be done, and could not find any other service with an example doing so. So I settled on doing this subdomain config, and if other things are needed, people can copy the nginx config from the service to their own config and modify it.

Regarding mysql, the problem with initialScript (and initialDbs) is that they are only executed on the *very first* start of mysql, i.e. when your dataDir is empty. So they're useless if you already had mysql running for something else. Otherwise I'd might use them to at least create the database. See #6963 and #25950.

I'm currently investigating using unix socket authentication instead of a password: https://mariadb.com/kb/en/mariadb/unix_socket-authentication-plugin/ (essentially: a unix user „piwik“ is automatically authenticated as mysql user „piwik“, same for „root“. If you did not know like me, the mysql root user of nixos is free for all by default… ) this would resolve the issue of telling the user an e.g. randomly generated password that they then would have to enter in the web interface.

Regarding your manpages error, no idea. ☹️  I can't reproduce that error, and danbst from IRC did test it for the restart problem and at least did not say anything.
I just rebased on current master, maybe that'll fix it?

Thanks alot for your testing! 😄 I'm glad I managed to make it explanatory enough.
