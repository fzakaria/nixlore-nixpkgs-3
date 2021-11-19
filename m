From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS setuid wrapper prevent running sudo in user namespace
Date: Fri, 19 Nov 2021 15:58:51 +0000
Message-ID: <42117.c974194691@nixpkgs.nixlore.dev>
In-Reply-To: <42117@nixpkgs.nixlore.dev>
References: <42117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42117#issuecomment-974194691
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled upon this as well. Thanks @rnhmjoj, your comment lead me to this general workaround:

```console
$ PATH="/run/current-system/sw/bin:$PATH" ./command-that-runs-in-userns.sh
```

This might be overly generic, or might need to be adapted in combination with other environments etc., but seems like a simple workaround.

Edit:

This version might be a bit cleaner:

```console
$ PATH=${PATH//:\/run\/wrappers\/bin/} ./command-that-runs-in-userns.sh
```

It simply removes all entries `/run/wrappers/bin` from `PATH` (and it assumes that there are entries before and after it in `PATH`) and thus doesn't otherwise reorder entries.

Edit: Of course this doesn't work for `fusermount`/`fusermount3`, because the path is hard-compiled into the executable there...: https://github.com/NixOS/nixpkgs/blob/320c5dc59396f30c409f901159c81d5b14264249/pkgs/os-specific/linux/fuse/common.nix#L55
