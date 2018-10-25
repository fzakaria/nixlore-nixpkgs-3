From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Security wrappers break in userns
Date: Thu, 25 Oct 2018 13:19:00 +0000
Message-ID: <49100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49100
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ unshare -r
# su ekleog
su: /nix/store/v6l2sacryfr88yqq0pq7sia8wfgm9q31-wrapper.c:203: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
```

The asserts of the file below break due to being in a userns.
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/wrappers/wrapper.c#L203-L204

This should either be solved by making the wrapper accept it or be a more indicative error. Unfortunately I don't have much time to check it out more right now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49100
