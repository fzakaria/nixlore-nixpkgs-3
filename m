From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 26 Jul 2019 16:53:55 +0000
Message-ID: <65041.c515525361@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-515525361
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FBGEMM works in https://github.com/stites/libtorch-nix/blob/master/deps/fbgemm.nix but, unfortunately, setup.py seems to hide arguments passed into `cmakeFlags` from cmake.

The problem, found in #61820, is that pytorch didn't have the fbgemm dependencies under submodule control until a commit in May (1.1.0 was released in April). Unfortunately, git submodules cannot be patched. Furthermore `$src` is read-only, so hard-coding cmake variables (via a preconfigure command: `sed -i '10a\\\nset(SOURCE_DIR ${source})' $src/CMakeLists.txt`) is also not an option.

Since FBGEMM is optional, I think the most simple solution is to put a version bound that disables FBGEMM unless pytorch is >1.1.0. This way FBGEMM will automatically turn on if someone bumps the version and forgets about this workaround. [According to the milestones](https://github.com/pytorch/pytorch/milestones), it looks like 1.1.1 might be cut for release soon.
