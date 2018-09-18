From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Validate meta.outputsToInstall
Date: Tue, 18 Sep 2018 14:12:20 +0000
Message-ID: <46834.c422409493@nixpkgs.nixlore.dev>
In-Reply-To: <46834@nixpkgs.nixlore.dev>
References: <46834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46834#issuecomment-422409493
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on master:

```
[1] grahamc@Morbo> time  nix-env -qa --json --file .  > /dev/null
nix-env -qa --json --file . > /dev/null  6.08s user 0.37s system 100% cpu 6.447 total
```

on this branch:

```
[141] grahamc@Morbo> time  nix-env -qa --json --file .  > /dev/null
nix-env -qa --json --file . > /dev/null  6.36s user 0.41s system 100% cpu 6.761 total
```

what do you think @edolstra?
