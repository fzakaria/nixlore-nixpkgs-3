From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krb5 should support the kernel keyring
Date: Tue, 10 Jul 2018 15:00:28 +0000
Message-ID: <43289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43289
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an ideal world, this would be as simple as adding the following

```
    ++ optionals (stdenv.hostPlatform.isLinux) [ keyutils ]
```

to the `buildInputs`. Unfortunately, `krb5` seems to be a dependency of `curl` which causes an infinite recursion bug during the Linux `stdenv` bootstrapping. I'm pretty familiar with bootstrapping on Darwin, but am less confident around the Linux one. Anyone have any hints for how to disable `keyutils` support during the bootstrap with minimal mess?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43289
