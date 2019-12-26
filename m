From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootbrowse in ROOT package cannot launch properly on macOS
Date: Thu, 26 Dec 2019 16:10:01 +0000
Message-ID: <76524.c569082344@nixpkgs.nixlore.dev>
In-Reply-To: <76524@nixpkgs.nixlore.dev>
References: <76524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76524#issuecomment-569082344
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yipengsun Yes, you are right about needing to source thisroot.sh. This is done automatically in our `setupHook` for `root`, so everything works when `root` is used in other nix builds and in nix-shell:
```
nix-shell -p root --run rootbrowse
```
nix-env does not run setupHook, so you would need to source it yourself, the way ROOT was intended to be used.

In nixpkgs we usually make sure that all of the binaries are wrapped or patched to be able to find their libraries in any environment, so this is considered to be a bug.
