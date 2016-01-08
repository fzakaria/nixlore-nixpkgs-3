From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error:_=E2=80=98/nix/var/nix/profiles/per-user/username?= =?utf-8?q?=E2=80=99_is_not_a_symlink?=
Date: Fri, 08 Jan 2016 17:31:43 +0000
Message-ID: <12244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12244
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `nix-env --delete-generations old`,
got:

```
error: ‘/nix/var/nix/profiles/per-user/username’ is not a symlink
```

Same for root.

What I have here:

```
> ll /nix/var/nix/profiles/per-user

total 8.0K
drwxr-xr-x 2 username users 4.0K Jan  8 18:45 username
drwxr-xr-x 2 root  root  4.0K Jan  8 18:45 root

root@hackbook> ll /nix/var/nix/profiles/per-user/root

total 4.0K
lrwxrwxrwx 1 root root 16 Jan  8 18:14 channels -> channels-44-link
lrwxrwxrwx 1 root root 60 Jan  8 17:37 channels-44-link -> /nix/store/7xfgvgir2ap2csm3l0fz1affwryazq7b-user-environment

root@hackbook> ll /nix/var/nix/profiles/per-user/username

total 8.0K
lrwxrwxrwx 1 username users 15 Oct 10 01:59 channels -> channels-1-link
lrwxrwxrwx 1 username users 60 Oct 10 01:59 channels-1-link -> /nix/store/27wr7i3ign059xzdfwc7rkm2dam7sr3m-user-environment
lrwxrwxrwx 1 username users 14 Sep  1 21:15 profile -> profile-6-link
lrwxrwxrwx 1 username users 60 Sep  1 21:15 profile-6-link -> /nix/store/zxn68vqsy4li8v99f8gaidw7v8s1azmh-user-environment

root@hackbook>
```

So, how it should looks like, maybe I mistaken once and have delete/change some necessary files?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12244
