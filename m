From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: install samba package
Date: Sat, 23 Nov 2019 13:45:27 +0000
Message-ID: <64683.c557799151@nixpkgs.nixlore.dev>
In-Reply-To: <64683@nixpkgs.nixlore.dev>
References: <64683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64683#issuecomment-557799151
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply.

The security concern is absolutely valid, though I'm not sure the analogy is completely applicable to the `environment.systemPackages`; and if we want to avoid `environment.systemPackages -= [ pkgs.samba ];` problem -- why use them at all then?

There are quite a lot of modules using it in `modules`:
```sh
git grep 'environment.systemPackages =' | wc -l
1360
```

Some modules are not really usuable without tools installed via `systemPackages`, so one could argue we can keep those.
For other modules tools they come with are usually needed but not absolutely necessary for them to function, so should we remove `environment.systemPackages` assignment for them?
For example `services/torrent/deluge.nix`.

In the end I'd want to have a clearer mental model when it's fine to use `environment.systemPackages` in a module.

The one I have right one is: "It's OK when some tool is needed more often than not."

There are two other ways I see:
1. Don't use it.
2. Use only if absolutely 100% necessary, and make patches to remove current violations.
