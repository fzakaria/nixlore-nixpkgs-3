From: "ericnorris" <ericnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: fix helper script paths
Date: Sun, 19 Jan 2020 17:24:55 +0000
Message-ID: <77993.c576026575@nixpkgs.nixlore.dev>
In-Reply-To: <77993@nixpkgs.nixlore.dev>
References: <77993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77993#issuecomment-576026575
X-GitHub-Login: ericnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @worldofpeace!

Understood, I'll use a feature branch for any contributions going forward.

Re: "a lot of the other scripts..." agreed, and to be honest I'm not very familiar with RPM packaging, so I'm not sure why I would have ran into this via `rpmbuild` while others wouldn't. It doesn't seem like this would be a  macOS-only thing.

Furthermore, I noticed that _something_ replaces the the `#!/bin/sh` part of the `find-{provides,requires}` script; even before my patch, it looked like this:

```sh
#!/nix/store/5arhyyfgnfs01n1cgaf7s82ckzys3vbg-bash-4.4-p23/bin/sh

/usr/lib/rpm/rpmdeps --define="_use_internal_dependency_generator 1" --provides
```

I'm curious how the `/bin/sh` reference was "fixed", and wonder why whatever was doing that didn't also fix the `/usr/lib/rpm` bit.

Anyhow, thanks again for the merge, and if someone more familiar with these things has a better approach, I'm all ears.
