From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression in clang 8 package with regards to -cc1as parameters
Date: Tue, 14 May 2019 21:14:27 +0000
Message-ID: <61501.c492412332@nixpkgs.nixlore.dev>
In-Reply-To: <61501@nixpkgs.nixlore.dev>
References: <61501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61501#issuecomment-492412332
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a command I can run to find out the previous version before I did `nixos-rebuild switch --upgrade` ?

Yes, you can get your channels history with:

```
sudo nix-env --list-generations --profile /nix/var/nix/profiles/per-user/root/channels
```

and try to figure out what channel number N you have. Then get the hash with:

```
cat /nix/var/nix/profiles/per-user/root/channels-N-link/nixos/.git-revision
```

or for the second last one:

```
cat /nix/var/nix/profiles/per-user/root/channels-$(sudo nix-env --list-generations --profile /nix/var/nix/profiles/per-user/root/channels | tail -n2 | head -n1 | awk '{print $1}')-link/nixos/.git-revision
```
