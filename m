From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: mount: No such file or directory
Date: Sun, 23 Jul 2017 20:18:52 +0000
Message-ID: <27574.c317279210@nixpkgs.nixlore.dev>
In-Reply-To: <27574@nixpkgs.nixlore.dev>
References: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-317279210
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reliably bisected the issue down to commit dfebb66f657240e5448a98d9efc90d4c66825274,
```
commit dfebb66f657240e5448a98d9efc90d4c66825274 (refs/bisect/bad)
Author: Jörg Thalheim <joerg@thalheim.io>
Date:   Tue May 30 08:47:09 2017 +0100

    systemd: v232 -> v233
    
    Changelog: https://github.com/systemd/systemd/blob/v233/NEWS
    
    Upgrade was pretty smooth. One notably change is the new hybrid cgroup
    mode: https://github.com/systemd/systemd/blob/v233/NEWS#L5 It should
    provide better compatibility with docker.
```
