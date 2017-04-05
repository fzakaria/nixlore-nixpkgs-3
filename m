From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shoule NIX_ENFORCE_PURITY really silently drop ld arguments?
Date: Wed, 05 Apr 2017 21:27:05 +0000
Message-ID: <24660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24660
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that in https://github.com/NixOS/nixpkgs/blob/225602d9f2fc5d437e4996c9697dd272d18846c0/pkgs/build-support/cc-wrapper/ld-wrapper.sh#L18 there is a wrapper around `ld` that silently drops paths given to `ld` if `NIX_ENFORCE_PURITY` is set, if those paths are outside of the nix store path.

That doesn't look like a good idea to me, it is really hard to debug when that happens and your link just fails and the only thing you do is `strace` all the way down to see what paths are missing.

Should it not simply fail instead, complaining about arguments that are outside the store path (and telling you which ones)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24660
