From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSHGuard shows could not initialize firewall
Date: Sat, 27 Jul 2019 04:37:13 +0000
Message-ID: <62874.c515651273@nixpkgs.nixlore.dev>
In-Reply-To: <62874@nixpkgs.nixlore.dev>
References: <62874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62874#issuecomment-515651273
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like that is due to `sshguard*` ipsets being created of different types than intended. I'm not sure where it's getting created with that though:

    # ipset -L
    Name: sshguard4
    Type: hash:ip
    Revision: 4
    Header: family inet hashsize 1024 maxelem 65536
    Size in memory: 88
    References: 1
    Number of entries: 0
    Members:
    
    Name: sshguard6
    Type: hash:ip
    Revision: 4
    Header: family inet6 hashsize 1024 maxelem 65536
    Size in memory: 104
    References: 2
    Number of entries: 0
    Members:

Whereas the script intends to create `hash:net` types which is why it returns with an error. I do not see where in the sshguard is `hash:ip` type of ipset getting created. I came across [this commit](https://bitbucket.org/sshguard/sshguard/commits/df73c1ab50be90466e25f42556cf75ca9fda4f07) though.
