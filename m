From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Wed, 13 Mar 2019 12:01:59 +0000
Message-ID: <57566.c472393910@nixpkgs.nixlore.dev>
In-Reply-To: <57566@nixpkgs.nixlore.dev>
References: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566#issuecomment-472393910
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess, the simplest solution is to add something like `networking.permanentIPv4` defaulting to `127.0.1.1` and use that in `/etc/hosts` generator.

Yeah, but having a primary IP-address is also kinda weird, in a world with multiple NIC's per host. On the other hand aliasing all statically configured addresses also seem like it might cause trouble, as you allure to.

We had to work around it with etcd as well, apparently, so it's not just ZooKeeper.

What's the purpose of the `127.0.1.1 $hostname` line? The sources I've found states the line is added to fix a quirk in gnome.

(thanks for the reply)
