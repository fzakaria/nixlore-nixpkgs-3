From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Fri, 13 Jan 2017 15:38:33 +0000
Message-ID: <16027.c272472648@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#issuecomment-272472648
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MaxMind say the (open source) databases are updated on the first tuesday of the month. So we actually only need to download once a month.

Because I don't like that the current service run on every boot, I've been thinking of this:

- One service is triggered by timer, once a month.
- One service is triggered by the /var/lib/geoip-database directory not existing (for initial setup).

Pro:
  - No needless running the service when there is nothing to do

Con:
  - A service configuration change will not cause a (re)run. I.e. if you change the list of databases, it won't be reflected in /var/lib/geoip-databases until next timer interval. (Or you trigger it yourself.)

I really like /var/lib/geoip-databases to be as accurate to the configuration as possible. But even with the current scheme (run every week, run on every boot), there is no _guarantee_ that things are OK. You still have to check if the service ran successfully. It's doing impure IO, after all :-)  Hence, I'm thinking it might be OK to just run the initial setup service once. If it fails that time, then oh well, look at "systemctl --failed" and restart it.

Thoughts?
