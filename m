From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl.bin depends on perl because of c_rehash
Date: Sat, 29 Oct 2016 09:06:21 +0000
Message-ID: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build a small docker image of a nodejs project I noticed that `openssl` depends on `perl`:

```
3.4M    /nix/store/55azyw1bcrzn8q5ganaav0cnqs2viwdn-openssl-1.0.2i
48M     /nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2
```

The reason for this runtime dependency is the inclusion of `c_rehash`:

```
# Perl c_rehash script, scan all files in a directory
# and add symbolic links to their hash values.
```

There are no references to `c_rehash` in nixpkgs. Would any oppose dropping this from `openssl-bin`?

/cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19965
