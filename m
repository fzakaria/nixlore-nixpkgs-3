From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I configure Cassandra's data/log/etc directories?
Date: Fri, 13 Jul 2018 19:31:48 +0000
Message-ID: <43296.c404931635@nixpkgs.nixlore.dev>
In-Reply-To: <43296@nixpkgs.nixlore.dev>
References: <43296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43296#issuecomment-404931635
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, no. Either you use cassandra NixOS module, or patch packages.

How would package patch look like? Essentially it should:
- provide cassandra wrapper, which selects some directory (home directory), probably in `~/.cassandra`. User may override this directory via env var
- links (or copies) cassandra "data" files there
- copies config file if it doesn't exist. Skips copy otherwise (to not overwrite user config)
- performs `cd ~/.cassandra`
- launches ./bin/cassandra

One more way is to do it yourself:
- `mkdir ~/.cassandra && cp -r $(nix-build '<nixpkgs>' -A cassandra) ~/.cassandra`
- `sudo chattr -i -R ~/.cassandra && sudo chown -R $USER ~/.cassandra && sudo chmod +w ~/.cassandra`

And one more way is to abuse `nix-shell`. Instead of running `nix-shell -p cassandra`, run
```
$ mkdir /tmp/cassandra_build
$ cd /tmp/cassandra_build
$ rm -rf ~/.cassandra
$ nix-shell '<nixpkgs>' -A cassandra
nix-shell$ unpackPhase && cd apache-cassandra-*
nix-shell$ export out=~/.cassandra
nix-shell$ eval "$installPhase"
nix-shell$ exit
$ ~/.cassandra/bin/cassandra
```
This same should work with Tomcat, Grakn and other Java bundles.
