From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-store can't export systemd closure: file has an unsupported type
Date: Wed, 15 Apr 2020 05:54:54 +0000
Message-ID: <85271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85271
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have some package have dependency on systemd package.

i want to export it, but it report "file has an unsupported type"

```
[op@my-200 nix]$ nix-store --export $(nix-store -qR /nix/store/4xn6z5k11ixb1sy278jn02bi40lh7aas-systemd-243.7) > larluo.closure
error: file '/nix/store/4xn6z5k11ixb1sy278jn02bi40lh7aas-systemd-243.7/example/systemd/user/systemd/notify' has an unsupported type

[op@my-200 nix]$ ls -l /nix/store/4xn6z5k11ixb1sy278jn02bi40lh7aas-systemd-243.7/example/systemd/user/systemd
total 0
srwxr-xr-x 1 root root 0 Mar 11 10:44 notify
srwxr-xr-x 1 root root 0 Mar 11 10:44 private

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85271
