From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Thu, 08 Aug 2024 11:40:03 +0000
Message-ID: <35299.c2275609792@nixpkgs.nixlore.dev>
In-Reply-To: <35299@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#issuecomment-2275609792
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```perl
>     $aio->mustFail(
>       "ceph osd pool ls | grep 'aio-test'",
>       "ceph osd pool delete aio-other-test aio-other-test --yes-i-really-really-mean-it"
> ```
> 
> @lejonet Why do we expect that the above two commands fail?
> 
> In #330226 it fails with
> 
> ```
> monA # Error EPERM: pool deletion is disabled; you must first set the mon_allow_pool_delete config option to true before you can destroy a pool
> ```
> 
> but I'm not sure that's what you wanted to test.

The reason why those two commands were expected to fail was 1. The aio-test pool was renamed to aio-other-test and thus there shouldn't be a aio-test anymore and 2. To verify that you can't remove a pool.

It can definitively be argued that this test doesn't need to test that, as that is pure ceph functionality and hopefully the ceph team has done those tests but for the sake of completeness I threw them into the test both because it goes quick to run those commands and we can then be sure that ceph functions as intended.
