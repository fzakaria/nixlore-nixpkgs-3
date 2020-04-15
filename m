From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Wed, 15 Apr 2020 21:01:29 +0000
Message-ID: <78810.c614277961@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-614277961
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mastodon v3.1.3 has been released, but something's going wrong on the `yarn2nix` side:
```
yarn install v1.22.4
[1/4] Resolving packages...
warning Lockfile has incorrect entry for "kind-of@^3.0.2". Ignoring it.
warning Lockfile has incorrect entry for "kind-of@^3.2.0". Ignoring it.
warning Lockfile has incorrect entry for "kind-of@^5.0.0". Ignoring it.
warning Lockfile has incorrect entry for "kind-of@^4.0.0". Ignoring it.
warning Lockfile has incorrect entry for "kind-of@^3.0.3". Ignoring it.
error Couldn't find any versions for "kind-of" that matches "^3.0.2" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
Error: Couldn't find any versions for "kind-of" that matches "^5.0.0" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
     at MessageError.ExtendableBuiltin (/nix/store/mciq1ywy9z2p942xwpa0c15avyvyzsbb-yarn-1.22.4/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/mciq1ywy9z2p942xwpa0c15avyvyzsbb-yarn-1.22.4/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/mciq1ywy9z2p942xwpa0c15avyvyzsbb-yarn-1.22.4/libexec/yarn/lib/cli.js:50632:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/mciq1ywy9z2p942xwpa0c15avyvyzsbb-yarn-1.22.4/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/mciq1ywy9z2p942xwpa0c15avyvyzsbb-yarn-1.22.4/libexec/yarn/lib/cli.js:321:13

```
I've truncated this, but it continues with an error for each version of "kind-of" for which it gave a warning.
