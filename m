From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scylladb don't compile on nixos
Date: Tue, 08 Oct 2019 01:37:43 +0000
Message-ID: <70049.c539275045@nixpkgs.nixlore.dev>
In-Reply-To: <70049@nixpkgs.nixlore.dev>
References: <70049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70049#issuecomment-539275045
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i build scylladb under redhat7(3.10.0-693.17.1.el7.x86_64)
it fail with following information:
```
[576/577] LINK (stripped) build/release/tests/perf/perf_checksum
[577/577] LINK (strippe) build/release/tests/perf/perf_idl
installing
cp: error writing '/nix/store/ckj609hn6clxk9nh5d7dwjqvzfzg608a-scylladb-3.0.5/build/release/tests/partitioner_tests.o': No space left on device
```

i have enough disk for it, but i don't understand why it occupy so huge size.
```
$ df -h
FileSystem                            Size    Used    Avail
/dev/mapper/rhel-root                  50G     33G     18G

$ du -sh /nix/store/ckj609hn6clxk9nh5d7dwjqvzfzg608a-scylladb-3.0.5/build/release
6.1G /nix/store/ckj609hn6clxk9nh5d7dwjqvzfzg608a-scylladb-3.0.5
```
