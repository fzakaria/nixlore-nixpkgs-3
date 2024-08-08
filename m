From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Thu, 08 Aug 2024 03:20:45 +0000
Message-ID: <35299.c2274876869@nixpkgs.nixlore.dev>
In-Reply-To: <35299@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#issuecomment-2274876869
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```perl
    $aio->mustFail(
      "ceph osd pool ls | grep 'aio-test'",
      "ceph osd pool delete aio-other-test aio-other-test --yes-i-really-really-mean-it"
```

@lejonet  Why do we expect that the above two commands fail?

In https://github.com/NixOS/nixpkgs/pull/330226 it fails with

```
monA # Error EPERM: pool deletion is disabled; you must first set the mon_allow_pool_delete config option to true before you can destroy a pool
```

but I'm not sure that's what you wanted to test.
