From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Thu, 02 Apr 2020 07:47:24 +0000
Message-ID: <83605.c607679774@nixpkgs.nixlore.dev>
In-Reply-To: <83605@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#issuecomment-607679774
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible that there was a bug introduced in [8d4509e](https://github.com/NixOS/nixpkgs/commit/8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b) for when there are multiple `*.dylib` files that have the same name?

I *think*, from reading that commit, that the code should try to create the same set of links before and after the commit. (Outside of cases of the bug that the commit was fixing.) If so, then this has probably behaved the same way since this `lib/links/` directory was introduced in #25537.


> When A depends on B, and B depends on C, and C has libC.so,
> we will take duplicate paths of libC.so.
> But the duplicated paths are all the same, so I think we can ignore this error.

If that's what's going on, then perhaps we can have the script check that: if the link already exists, it should point to the same path we were going to create it with. Then if it doesn't, we create it just like we do now.
