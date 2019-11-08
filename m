From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox failing to build due to rustc update
Date: Fri, 08 Nov 2019 08:30:16 +0000
Message-ID: <73023.c551434408@nixpkgs.nixlore.dev>
In-Reply-To: <73023@nixpkgs.nixlore.dev>
References: <73023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73023#issuecomment-551434408
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last words in the log:
https://hydra.nixos.org/build/105989490/nixlog/1/raw
```
error[E0204]: the trait `Copy` may not be implemented for this type
  --> /build/firefox-70.0.1/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/style-c564edf60d55a972/out/gecko/structs.rs:23:287610
   |
23 | # [ allow ( non_snake_case , non_camel_case_types , non_upper_case_globals ) ] ...
```
Maybe this commit affects the problem.
```
commit 14ee26ccf5cf5f1d320a0a5d249a6b6ae3f2b105
Author: Eelco Dolstra <edolstra@gmail.com>
Date:   Thu Nov 7 15:04:06 2019 +0100

    rustc: 1.38.0 -> 1.39.0
```
