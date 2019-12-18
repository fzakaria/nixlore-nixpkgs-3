From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Wed, 18 Dec 2019 19:42:46 +0000
Message-ID: <75888.c567181965@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-567181965
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we could pass `--warning=no-file-changed`, wrap the `tar` usage in `set +x`/`set -x` and manually check the exit code of running `tar`. Only if the exit code is `0` or `1` do we say it succeeded, otherwise, if it is `2`, it failed and the script fails.
