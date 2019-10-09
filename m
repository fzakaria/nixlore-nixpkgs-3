From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scylladb build produce huge file size.
Date: Wed, 09 Oct 2019 01:57:40 +0000
Message-ID: <70825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70825
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i build scylladb under redhat7(3.10.0-693.17.1.el7.x86_64)
it fail with following information:
```
$ nix-env -f '<nixpkgs-unstable>' -iA scylladb
...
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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70825
