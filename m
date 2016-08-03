From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to Hydra module
Date: Wed, 03 Aug 2016 07:28:31 +0000
Message-ID: <17469.c237163572@nixpkgs.nixlore.dev>
In-Reply-To: <17469@nixpkgs.nixlore.dev>
References: <17469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17469#issuecomment-237163572
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose upstream Hydra has the same issue. 

```
NIX_REMOTE_SYSTEMS = concatStringsSep ":" cfg.buildMachinesFiles;
```

So if `buildMachinesFiles` is empty, `NIX_REMOTE_SYSTEMS` will be empty too.

On the other hand, Hydra uses `/etc/nix/machines` when `NIX_REMOTE_SYSTEMS` is empty, see  https://github.com/NixOS/hydra/blob/master/src/lib/Hydra/Helper/Nix.pm#L306

So if I understand the code correctly, current default behavior is that Hydra web interface list machines defined in `/etc/nix/machines` but the builder will not use it as `NIX_REMOTE_SYSTEMS` is empty.
