From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP extend gitolite module to allow declarative configuration.
Date: Sat, 11 Jul 2015 13:39:00 +0000
Message-ID: <7949.c120619739@nixpkgs.nixlore.dev>
In-Reply-To: <7949@nixpkgs.nixlore.dev>
References: <7949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7949#issuecomment-120619739
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, the gitolite-admin key is just used for initialization of the gitolite-admin repo and because I do not use it if mutables = false, it would be unnecessary to define.

But of course you can define your repos in the following way by specifying your gitolite-admin key in nix.

```
services.gitolite = {
  mutable = false;
  keys = {
    myAdminKey = "ssh-rsa AAAA...== testuser@somepc";
  };
  repos = {
    foo = {
      myAdminKey = "RW+";
    };
  };
}
```

Its only important, that the key and the user, in the repos attribute set, are defined by the same attribute name.
