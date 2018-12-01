From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Sat, 01 Dec 2018 22:16:35 +0000
Message-ID: <47608.c443462824@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-443462824
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shosti can you try this?

```
$ nix-env -p zoom-dedicated -i -- nix zoom-us
$ nix-env --switch-profile zoom-dedicated
$ sudo -u $(whoami) env PATH=$PWD/zoom-dedicated/bin zoom-us
```

Just to be sure environment doesn't influence zoom. To switch to your original profile
```
$ nix-env --switch-profile /nix/var/nix/profiles/per-user/$(whoami)/profile
```
