From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix error handling and return code
Date: Thu, 15 Feb 2018 19:50:12 +0000
Message-ID: <35017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35017
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

there is a bug in `nix-prefetch-git` which makes our implementation of `dep2nix` impossible, since the error handling is not working at all.

the cause for the problem is that `https://golang.org/x/net` is not a git repository at all and therefore `nix-prefetch-git` should fail with an exit code != 0 which is not the case.

###### the output before the change A

```
nix-prefetch-git https://golang.org/x/net --rev f5dfe339be1d06f81b22525fe34671ee7d2c8904
Leeres Git-Repository in /tmp/git-checkout-tmp-77RGm6hA/net-f5dfe33/.git/ initialisiert
fatal: https://golang.org/x/net/info/refs not valid: is this a git repository?
fatal: https://golang.org/x/net/info/refs not valid: is this a git repository?
Unable to checkout f5dfe339be1d06f81b22525fe34671ee7d2c8904 from https://golang.org/x/net.
joachim@lenovo-t530 /tmp> echo $status
1
```

###### the output before the change A (with --quiet)

```
nix-prefetch-git https://golang.org/x/net --rev f5dfe339be1d06f81b22525fe34671ee7d2c8904 --quiet
{
  "url": "https://golang.org/x/net",
  "rev": "f5dfe339be1d06f81b22525fe34671ee7d2c8904",
  "date": "",
  "sha256": "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5",
  "fetchSubmodules": true
}
joachim@lenovo-t530 /tmp> echo $status
0
```

WARNING: exit code should still be 1 and not 0!

###### the output after the change B

```

[nix-shell:~/Desktop/projects/nixcloud/dep2nix/src/github.com/nixcloud/dep2nix]$ ./nix-prefetch-git https://golang.org/x/net --rev f5dfe339be1d06f81b22525fe34671ee7d2c8904 
Leeres Git-Repository in /run/user/1000/git-checkout-tmp-9SXKa8i0/net-f5dfe33/.git/ initialisiert
fatal: https://golang.org/x/net/info/refs not valid: is this a git repository?
fatal: https://golang.org/x/net/info/refs not valid: is this a git repository?

[nix-shell:~/Desktop/projects/nixcloud/dep2nix/src/github.com/nixcloud/dep2nix]$ echo $?
1
```

###### the output after the change B (with --quiet)

```
[nix-shell:~/Desktop/projects/nixcloud/dep2nix/src/github.com/nixcloud/dep2nix]$ ./nix-prefetch-git https://golang.org/x/net --rev f5dfe339be1d06f81b22525fe34671ee7d2c8904 --quiet

[nix-shell:~/Desktop/projects/nixcloud/dep2nix/src/github.com/nixcloud/dep2nix]$ echo $?
1

```

###### Things done

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35017
base-commit: bfcb2950068081a9612a294fabd5983f2ed3e6cf
