From: "maninalift" <maninalift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Tue, 14 Mar 2017 22:09:45 +0000
Message-ID: <19703.c286576942@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-286576942
X-GitHub-Login: maninalift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor - in order to solve the app directory issue, to be able to run the `occ` setup script plus a couple of other issues, i modified the module to copy the entire package into `/var/log/ñextcloud`, do the same `chmod`s as in your module and serve the site from that directory. After setting up the database and running the setup script i was able to log in. Things seem mostly to be working but on the admin page i am greeted with a host of messages telling me that headers are not correctly set which should be given the config (same origin etc). Not quite sure where to go next although i suspect the fix is simple. Also i.attempted to run the nextcloud update from within the web interface which complained it was not able to write to the directory.

Clearly the originator is using this config successfully,  so I may ask him for help.
