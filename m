From: "ssgen" <ssgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager and dnsmasq binary
Date: Fri, 01 May 2015 06:27:00 +0000
Message-ID: <7593.c98057722@nixpkgs.nixlore.dev>
In-Reply-To: <7593@nixpkgs.nixlore.dev>
References: <7593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7593#issuecomment-98057722
X-GitHub-Login: ssgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have attached to NetworkManager pid, and here is the path it looks for dnsmasq binary:

1347  open("/var/run/nm-dnsmasq-enp0s10.pid", O_RDONLY|O_LARGEFILE) = -1 ENOENT (No such file or directory)
1347  access("/usr/local/sbin/dnsmasq", F_OK) = -1 ENOENT (No such file or directory)
1347  access("/usr/sbin/dnsmasq", F_OK) = -1 ENOENT (No such file or directory)
1347  access("/sbin/dnsmasq", F_OK)     = -1 ENOENT (No such file or directory)

but dnmasq can be found at: /run/current-system/sw/bin/dnsmasq

I'll try with:

"--with-dnsmasq=/run/current-system/sw/bin/dnsmasq"

and post results.

Regards.
