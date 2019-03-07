From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Thu, 07 Mar 2019 15:09:22 +0000
Message-ID: <57017.c470563069@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-470563069
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/7qnming9jgiqb6hk2pqfmgp4dn60vs5r-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
    main()
  File "/nix/store/7qnming9jgiqb6hk2pqfmgp4dn60vs5r-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
    assert list(data.keys()) == ["source"]
AssertionError
```
@andir This assertion is you catch because `cargo vendor` program fails with segmentation fault. You can see it in `dmesg` log.

Looks like:
```
[ 1277.594384] cargo-vendor[18115]: segfault at 318 ip 00007ffff7f93ac5 sp 00007ffffffedfe0 error 4 in libcurl.so.4.5.0[7ffff7f4e000+61000]
```
