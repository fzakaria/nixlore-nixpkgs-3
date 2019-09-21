From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komodo-python3-dbgp: init at 11.1.1
Date: Sat, 21 Sep 2019 15:38:15 +0000
Message-ID: <69198.c533807347@nixpkgs.nixlore.dev>
In-Reply-To: <69198@nixpkgs.nixlore.dev>
References: <69198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69198#issuecomment-533807347
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, there is [a common bug](https://github.com/vim-vdebug/vdebug/issues/157) I'm not sure whether adding it to the nixpkgs would be the wiser decision as we are not sure if upstream (which is essentially a pip packager we rely upon) would be willing to include it in it's distribution.

I use the following nix overlay in the meantime:

```nix
self: super:

{
  komodo-python3-dbgp = super.komodo-python3-dbgp.overrideAttrs (oldAttrs: rec {
    patches = [
      (self.fetchpatch {
        url = "https://gist.githubusercontent.com/doronbehar/2a8e9a76cb0d9c72caf8ab0b9847b4bc/raw/94ddbb3e7c2fb46a05ce23fa635d70762ccbb4da/git.patch";
        sha256 = "1qy9k6m5gdnlf3gq4piiivmbvh0rl1bk9jd7mhyn7lfs76hhkild";
      })
    ];
  });
}
```
