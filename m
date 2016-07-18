From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Too limited interface for declarative user management
Date: Mon, 18 Jul 2016 16:30:01 +0000
Message-ID: <17069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17069
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This second conditional is not pure. 

```
 if ($u->{createHome} && ! -e $u->{home}) {
```

Obvious solution: add configuration options in order to be able to declare everything. In particular the owner of the homedir (which is not always the user), and the chmod bits. 

In general, I would like to see people to be _very_ unassuming about what people might want to configure. As such, "defaults" are great, but hard-coding (which is providing defaults without escape hatches), is not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17069
