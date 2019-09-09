From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 09 Sep 2019 17:10:34 +0000
Message-ID: <68193.rc322355192@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r322355192
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +            // in the list or attribute set that doesn't name an option -- the "root" in "users.users.root.name".
> +        } else if (v.type != tAttrs) {
> +            throw Error("attribute '%s' in path '%s' attempts to index a value that should be a set but is %s", attr,
> +                        path, showType(v));
> +        } else {
> +            auto const & next = v.attrs->find(ctx->state->symbols.create(attr));
> +            if (next == v.attrs->end()) {
> +                throw Error("attribute '%s' in path '%s' not found", attr, path);

Not sure exactly why, but this error gets thrown with paths that contain `.`, e.g.:
```
$ nix eval '(with import <nixpkgs/nixos> {}; config.systemd.services."tinc.lugnet".serviceConfig.ExecStart)'
"/nix/store/v30a9csfl2w6wrj6lg24r09p946pvqy6-tinc-1.1pre17/bin/tincd -D -U tinc.lugnet -n lugnet -R --pidfile /run/tinc.lugnet.pid -d 0"
$ ./result/bin/nixos-option 'systemd.services."tinc.lugnet".serviceConfig.ExecStart'
error: attribute 'tinc.lugnet' in path 'systemd.services."tinc.lugnet".serviceConfig.ExecStart' not found
An error occurred while looking for attribute names. Are you sure that 'systemd.services."tinc.lugnet".serviceConfig.ExecStart' exists?
```
That said, I love that this _will_ presumably support attr names with dots in them!
