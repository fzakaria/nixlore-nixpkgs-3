From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Install_git=E2=80=99s_bash_completion_so_that_i?= =?utf-8?q?t_is_loaded_on_demand?=
Date: Wed, 06 Nov 2019 10:14:58 +0000
Message-ID: <68366.c550242276@nixpkgs.nixlore.dev>
In-Reply-To: <68366@nixpkgs.nixlore.dev>
References: <68366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68366#issuecomment-550242276
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my case (by default?) `__load_completion` does not include the profile-based directory `~/.nix-profile/share/bash-completion/completions` where `git` completion is put

Try add this to your shell startup (prior to sourcing `bash_completion.sh`):

    if [[ -d "$HOME/.nix-profile/share" ]]; then
        XDG_DATA_DIRS="$HOME/.nix-profile/share${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
    fi
