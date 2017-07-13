From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support High Sierra on Darwin
Date: Thu, 13 Jul 2017 02:31:51 +0000
Message-ID: <27318.c314952699@nixpkgs.nixlore.dev>
In-Reply-To: <27318@nixpkgs.nixlore.dev>
References: <27318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27318#issuecomment-314952699
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @LnL7!

Okay, so anyone who wants to test it on 10.13 can use this magic installer link hosted on my very reputable Dropbox account and gist 😉 

```sh
curl https://gist.githubusercontent.com/copumpkin/8373ae6c89236989ae4296771ba5aa14/raw/684cd2edb9b250d24f8737a17a7295b1142e6651/nix-install.sh | sh
```

This will install Nix 1.12 not because it needs 1.12 but because that's what @domenkozar's [PR](https://github.com/NixOS/nix/pull/1459) did and I was too lazy to cherry-pick it over to 1.11 maintenance 😄

Also, the default channel it downloads will be wrong (it'll point to expressions that don't support 10.13 and download binary cache binaries that crash), so after you install it you should point your nixpkgs against the tree in this PR.

P.S: I also had to patch out the weird `rpath` stuff in `aws-sdk-cpp` that I mention in [here](https://github.com/NixOS/nixpkgs/issues/27348), or the install tarball was 170MB (vs. 13MB here)
