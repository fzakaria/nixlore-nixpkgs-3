From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spamassassin: sa-learn command does not work
Date: Wed, 27 Sep 2017 12:13:08 +0000
Message-ID: <29414.c332501155@nixpkgs.nixlore.dev>
In-Reply-To: <29414@nixpkgs.nixlore.dev>
References: <29414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29414#issuecomment-332501155
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# issues

nixos is about purity and the way i modified the spamassassin module is to make it pure. now you are asking to be less pure. 

i assume that `sa-learn`, as probably all sa-related tools, look into `/etc/spamassassin` by default. `spamd` as well as `sa-learn` support the `siteconfigpath` option but it might be hard to debug to use a custom path per virtual user for the configuration if there is a global fallback, `/etc/spamassassin` which migtht accidentially be used as a fallback.

# future

i want to extend the `nixcloud email` abstraction to use `sa-learn` on a per virtual user basis with a custom learning per virtual user and not one config per server. that has not been implemented yet but i'm pretty close.

# summary

with the impure patch i provided you can use the traditional `/etc/spamassassin` symlink to access your configuration. i'd liked if you would agree to use that patch and wait for the 'per virtual user' example config and adapt to that later on.
