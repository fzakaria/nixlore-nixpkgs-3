From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid installation instructions
Date: Thu, 17 Jan 2019 16:38:23 +0000
Message-ID: <54181.c455240296@nixpkgs.nixlore.dev>
In-Reply-To: <54181@nixpkgs.nixlore.dev>
References: <54181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54181#issuecomment-455240296
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening this! I noticed this too but forgot to make an issue.

So this is part of the macOS section? I think the issue is whether you are using GNU coreutils or Apple's file_cmds. Apple's file_cmds needs the lower case:

https://opensource.apple.com/source/file_cmds/file_cmds-272.220.1/dd/args.c.auto.html

while GNU's coreutils needs the upper case.

I propose just rewriting the instructions so that it reads:

```
sudo /usr/bin/dd bs=1m if=nix.iso of=/dev/rdiskN
```

To require the least assumptions.
