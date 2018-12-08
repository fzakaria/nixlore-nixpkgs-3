From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: keep wrapper's WM_CLASS consistent with unwrapped binary
Date: Sat, 08 Dec 2018 03:59:08 +0000
Message-ID: <44909.r182931113@nixpkgs.nixlore.dev>
In-Reply-To: <44909@nixpkgs.nixlore.dev>
References: <44909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44909#pullrequestreview-182931113
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From what I understand, you remove binaries of `zathura_core` by separating them into a separate output `bin`, which you later omit in the `paths` for `symlinkJoin`. The remaining parts are separated into three outputs `man`, `dev` and `out`, but they don't do much for the user because `zathura_core` is not exposed at the moment. You could instead do `rm "$out/bin/zathura"` in `postBuild` of the wrapper and then `makeWrapper` the same way as you do now. Your way appears to me to be a bit implicit, but also it is a bit less hacky (no making and then deleting a symlink).

The other thing that you do is you remove one layer of wrappers, which renders `zathura_core` potentially unable to locate `file`, but this should be fine as long as we don't expose `zathura_core` to the users.

Overall, I think, this PR is good and it does solve the problem.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
