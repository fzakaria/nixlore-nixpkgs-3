From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Tue, 10 Apr 2018 01:07:59 +0000
Message-ID: <38369.c379941413@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-379941413
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnchildren I think I have an idea as to what the purpose of `cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl}` is for. The custom build environment creates its own store path. It looks almost exactly the same the normal `postgresql` store path. Except that it now has its own `share/extensions` directory. That contains the postgis symlinks.

The `postBuild` command removes the symlinks to `pg_config`, `postgres`, `pg_ctl`, and instead copies the `postgres`, `pg_config`, `pg_ctl` into the custom build environment. However all the other `bin` commands that `postgresql` exports is still in the custom environment, it's just they are symlinks back to the original `postgresql` store path.

I understand why this is needed for `postgres` since it later is applied to the `wrapProgram` command. But what is the point of removing the symlinks and copying over the commands of `pg_config` and `pg_ctl`? Wouldn't they still work as symlinks?

The only thing I can imagine is that by copying it to the custom build environment, the programs are aware of the postgis extension that is in the `share/extensions`. However I'm not sure what commands would need to be aware of the `postgis` extensions to work properly. Surely `pg_ctl` doesn't need to be aware of it.

Also the standard `postgresql` service expression also does the exact same thing, and it is meant to work across any kind of extensions, so it only copies over `postgres`, `pg_config` and `pg_ctl`. Who made this choice and why?

https://github.com/NixOS/nixpkgs/blob/b2f53c76f83cbe91bb9c765b7a3aaaa50336d653/nixos/modules/services/databases/postgresql.nix#L122-L136

It does explicitly mention the duplication of the executables. But why only duplicate those 3? Will there be edge cases where other commands will also need to be copied over to work properly with new extensions?
