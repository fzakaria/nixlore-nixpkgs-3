From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Sat, 30 Jul 2016 09:29:31 +0000
Message-ID: <15653.c236355607@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-236355607
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddhanathan the problem persists for me unfortunately.

```
~ systemctl --user --no-pager          
Failed to list units: Process org.freedesktop.systemd1 exited with status 1
~ nixos-version
16.09.git.125ffff (Flounder)
~ nix-env --version
nix-env (Nix) 1.11.2
~ date
Sat Jul 30 11:26:43 CEST 2016
```

The thing is, the issue is somewhat flakey and sometimes i even have it seen disappear. i do not know how to triage this. maybe it is due to low disk space. i will update the comment once i cleaned my root disk.

Update: no change with an emptier disk.

as root running:

```
~ systemctl --user
Failed to connect to bus: No such file or directory
```

but this may be related to an env virable not being set correctly.
