From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Tue, 04 Dec 2018 13:58:01 +0000
Message-ID: <51044.c444108317@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-444108317
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Each time I restart nextcloud-client, I'm prompted with You have been logged out of my@email.com as user me. Please login again, with the following screen.

hmm... I use my change already in my local setup and it works fine. Simply opening `nextcloud` and I'm logged in and it tries to sync changes.

> Not sure the compatibility with owncloud is very important

Not sure either. But please not that there's `pkgs.owncloud-client` as well. I can't test this though, I'm using Nextcloud only at work and privately.

> Is there anything else that should be installed ?

I don't think so. I figured that if the daemon is running, this should be fine.

> Note: The prompt is not the same as what I had when the keyring was improperly configured in the old version of nextcloud-client, I just had to type my password again, while in this case a get an iframe to get the token.

Which prompt do you mean? When I login in a fresh setup, the keyring asks me to unlock it with my master passphrase and then I'm logged in.

Btw the more I think about this: is it possible that you had 2.3 before testing this? I'm not sure, but this may be related to the config "migration" that happens when using the 2.5 client with 2.3 config.

> Upon testing, within gnome3, I did notice the first issue @M-Gregoire pointed out.
Looks like it didn't unlock the keyring.

Thanks for trying this out. Maybe this is gnome related (as said, I couldn't reproduce this yet), I'll try this out in a Gnome VM later this week ;)
