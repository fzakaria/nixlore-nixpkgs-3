From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Install_git=E2=80=99s_bash_completion_so_that_i?= =?utf-8?q?t_is_loaded_on_demand?=
Date: Thu, 07 Nov 2019 08:35:27 +0000
Message-ID: <68366.c550977973@nixpkgs.nixlore.dev>
In-Reply-To: <68366@nixpkgs.nixlore.dev>
References: <68366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68366#issuecomment-550977973
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if I set it to only my value, I'll lose completions loaded from the base OS (I'm on MacOS) if there are any.

You can include the default values like this:

    if [[ -d "$HOME/.nix-profile/share" ]]; then
        XDG_DATA_DIRS="$HOME/.nix-profile/share:${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"
    fi

These defaults are from the XDG Base Directory Specification so they will not change in `bash_completion.sh` (i.e. it is safe to copy/paste them to your profile).

However, I do not think it makes sense to source completions from those locations when you use nixpkgs, only directories controlled by the nix package manager should be referenced by your system to ensure everything is in a known state / reproductible.

> There might be some other use cases for that variable I'm not aware of, so I think it would be better to either populate `XDG_DATA_DIRS` fully in `~/.nix-profile/etc/profile.d/nix.sh`, or to not touch it at all and to use some other variable only for completions.

I think it would be ideal if it was setup in `~/.nix-profile/etc/profile.d/nix.sh` so that completions would work out-of-the-box.

But lack of default setup just means that we must do it manually in our custom shell startup scripts, not that we should avoid touching the variable.

I strongly encourage you to look into this and possibly submit a pull request to change this or at least get a conversation started somewhere where those more knowledgeable about this can weigh in on the pros and cons.

If you google for `XDG_DATA_DIRS` and NixOS, this is not the only issue caused by lack of useful default value, e.g. the [Nix Cookbook](https://nixos.wiki/wiki/Nix_Cookbook) also mentions that users must setup `XDG_DATA_DIRS` for the Desktop Environment to find `.desktop` files.
