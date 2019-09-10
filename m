From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Install_git=E2=80=99s_bash_completion_so_that_i?= =?utf-8?q?t_is_loaded_on_demand?=
Date: Tue, 10 Sep 2019 07:11:18 +0000
Message-ID: <68366.c529804041@nixpkgs.nixlore.dev>
In-Reply-To: <68366@nixpkgs.nixlore.dev>
References: <68366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68366#issuecomment-529804041
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we have a new way to install these completion files #68329 that you could try here.

I wanted it to be simple to follow the change (for the reviewer) and to stay with the existing style of the `postInstall` phase. Bringing in a shell helper function for one of several files installed would look a little out of place.

But I can revise the commit if desired. In that case, I would also suggest using `install -D` instead of `mkdir` followed by `ln` and to not install `git-prompt.sh` into `bash_completion.d`. I believe the latter is done to automatically source it, but that cannot be relied upon, nor should it really be automatically sourced, and the file is already copied to `share/git`.
