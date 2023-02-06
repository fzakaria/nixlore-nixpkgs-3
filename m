From: "simensen" <simensen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutagen doesn't install mutagen agents
Date: Mon, 06 Feb 2023 01:45:49 +0000
Message-ID: <81219.c1418373820@nixpkgs.nixlore.dev>
In-Reply-To: <81219@nixpkgs.nixlore.dev>
References: <81219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81219#issuecomment-1418373820
X-GitHub-Login: simensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xenoscopic @orivej I can open a brand new issue about this, but wanted to get a quick check from you about a problem I'm having with this.

I'm getting the following when extracting an agent:

```
Extracting agent...
Error: unable to connect to beta: unable to connect to endpoint: unable to dial agent endpoint: unable to install agent: unable to get agent for platform: unable to locate agent bundle (search paths: [/Users/beausimensen/.nix-profile/bin /Users/beausimensen/.nix-profile/bin/nix/store/kir3243y2wqsxz762pmj0kvd5b7hk2c7-mutagen-0.16.0/libexec])
```

The libexec path appears to be appended to the `.nix-profile/bin` directory for some reason. I don't know if this is an issue w/ nixpkgs or mutagen but would be happy to help track it down and (maybe) fix it.

```
beausimensen@Beaus-MacBook-Pro whrc-portal % ls -l /Users/beausimensen/.nix-profile/bin/mutagen
lrwxr-xr-x 1 root wheel 70 Dec 31  1969 /Users/beausimensen/.nix-profile/bin/mutagen -> /nix/store/kir3243y2wqsxz762pmj0kvd5b7hk2c7-mutagen-0.16.0/bin/mutagen
beausimensen@Beaus-MacBook-Pro whrc-portal % ls -l /Users/beausimensen/.nix-profile/bin/nix/store/kir3243y2wqsxz762pmj0kvd5b7hk2c7-mutagen-0.16.0/libexec
ls: cannot access '/Users/beausimensen/.nix-profile/bin/nix/store/kir3243y2wqsxz762pmj0kvd5b7hk2c7-mutagen-0.16.0/libexec': No such file or directory
beausimensen@Beaus-MacBook-Pro whrc-portal % ls -l /nix/store/kir3243y2wqsxz762pmj0kvd5b7hk2c7-mutagen-0.16.0/libexec
total 0
lrwxr-xr-x 1 root wheel 87 Dec 31  1969 mutagen-agents.tar.gz -> /nix/store/nvyj8id029ighslr27jwb3plrrsm94gk-mutagen-agents-0.16.0/mutagen-agents.tar.gz
beausimensen@Beaus-MacBook-Pro whrc-portal % ls -l /nix/store/nvyj8id029ighslr27jwb3plrrsm94gk-mutagen-agents-0.16.0/mutagen-agents.tar.gz
-r--r--r-- 1 root nixbld 77M Dec 31  1969 /nix/store/nvyj8id029ighslr27jwb3plrrsm94gk-mutagen-agents-0.16.0/mutagen-agents.tar.gz
```

So, it looks like the file is there, but the search path is treating the absolute path for `/nix/store/...` as if it was relative to the `bin` path.

I suspect it has to do with the liberal usage of symlinks in nix tripping something up. I'm just too new to golang and nix to have any idea how to fix this.
