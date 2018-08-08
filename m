From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Wed, 08 Aug 2018 15:23:31 +0000
Message-ID: <10183.c411445665@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-411445665
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just setup a new server and I gave this some time. In my installation adding networking.search or adding the hostname to networking.hosts doesn't help until I stopped nscd, after that `hostname --fqdn` and `dnsdomainname` gave the right results. Looking at the contents of nssswitch i see entries for the systemd-supplied `mymachines`  and `myhostname` and I'm wondering if those  are the culprit
