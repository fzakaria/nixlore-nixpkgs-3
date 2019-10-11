From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: difference package version between nix-shell and nix-env
Date: Fri, 11 Oct 2019 08:02:42 +0000
Message-ID: <70959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70959
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have no idea why nix-shell use the old cargo-1.32.0 version.
```
[nix-shell:~/my-repo]$ nix-shell --version
nix-shell (Nix) 2.2.2

[nix-shell:~/my-repo]$ nix-env --version
nix-env (Nix) 2.2.2

[nix-shell:~/my-repo]$ nix-channel --list
nixpkgs https://nixos.org/channels/nixos-19.03
nixpkgs-static https://github.com/NixOS/nixpkgs/archive/88ae8f7d.tar.gz
nixpkgs-unstable https://nixos.org/channels/nixpkgs-unstable

[nix-shell:~/my-repo]$ nix-env -f '<nixpkgs-unstable>' -qa cargo | head
cargo-1.37.0

[nix-shell:~/my-repo]$ nix-shell '<nixpkgs-unstable>' -p cargo --run 'cargo new aaa' 
these paths will be fetched (107.63 MiB download, 330.38 MiB unpacked):
  /nix/store/2admd4nddkppaq6viiihp8fcg5cgf5mn-rustc-1.32.0
  /nix/store/5ki3q47nihlmyx5h89pbxb1v972fjr6b-libgit2-0.26.6
  /nix/store/a0rz4s781sw9gfi2hvncw577ahh74x3r-libffi-3.2.1
  /nix/store/bz1afvq6whfiqi7i64cnw7wrdvpqp3f7-llvm-7.0.1-lib
  /nix/store/lxwiqmrq3j16s9p2vn9cg6fkl4i1cx1f-cargo-1.32.0
  /nix/store/mdqgbiwlri4mrn1wlk371vxncfpy706z-http-parser-2.9.0
  /nix/store/v0rhfdxfhr29rqj45fng3gjp58wk5w43-nss-cacert-3.46
  /nix/store/v29r87frw519ypibh0khi86q3lfq75fn-libxml2-2.9.9
copying path '/nix/store/v0rhfdxfhr29rqj45fng3gjp58wk5w43-nss-cacert-3.46' from 'https://cache.nixos.org'...
copying path '/nix/store/mdqgbiwlri4mrn1wlk371vxncfpy706z-http-parser-2.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a0rz4s781sw9gfi2hvncw577ahh74x3r-libffi-3.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v29r87frw519ypibh0khi86q3lfq75fn-libxml2-2.9.9' from 'https://cache.nixos.org'...
copying path '/nix/store/5ki3q47nihlmyx5h89pbxb1v972fjr6b-libgit2-0.26.6' from 'https://cache.nixos.org'...
^Cerror: interrupted by the user

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70959
