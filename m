From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 16 Sep 2019 17:38:13 +0000
Message-ID: <68193.rc324799413@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc322355192@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc322355192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r324799413
X-GitHub-Login: chkno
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

I don't have a `tinc.lugnet` service on my machine, but I do have a `environment.etc."host.conf".text`, which is a path with a dot in it.  Note that the interaction with shell quoting is somewhat confusing -- one must quote the paths to keep the shell from eating them:

```
$ ./result/bin/nixos-option environment.etc."host.conf".text
error: At 'conf' in path 'environment.etc.host.conf.text': Attribute not found

$ ./result/bin/nixos-option environment.etc.\"host.conf\".text
Value:
"multi on"

$ ./result/bin/nixos-option 'environment.etc."host.conf".text'
Value:
"multi on"
```
