From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 13 Aug 2019 18:34:28 +0000
Message-ID: <65724.c520955342@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-520955342
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions @jonringer. I'll address the points you've made in the review there.

As for the `outptus` issue, do you by any chance can predict (I don't want to go into another build before I'm more confident) if the ZSH and Bash completion will be available in the (default) `"out"` output?

Also, the executables don't depend on the `.so` libraries in `$out/lib/`. I've checked that with `ldd` in the previous (successful) compilations which hadn't had multiple outputs. If so, while hopping they won't be included in the `"out"` output, do you the completions should arrive at `"lib"`?

While reading `pkgs/build-support/setup-hooks/multiple-outputs.sh`, I couldn't figure out how is the `lib` output is handled.. There are the functions `_multioutDocs` and `_multioutDevs` which I understand but there is no `_multioutLibs`.

Does this line:

https://github.com/NixOS/nixpkgs/blob/6b135bf76422414a09b4308a6f007861aa6ecd21/pkgs/build-support/setup-hooks/multiple-outputs.sh#L36-L39

mean that it's just always moved to `"out"`?
