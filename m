From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidprompt: init at 2018-05-21
Date: Wed, 18 Sep 2019 15:11:03 +0000
Message-ID: <66429.c532729883@nixpkgs.nixlore.dev>
In-Reply-To: <66429@nixpkgs.nixlore.dev>
References: <66429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66429#issuecomment-532729883
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://superuser.com/questions/176783/what-is-the-difference-between-executing-a-bash-script-vs-sourcing-it both execution and sourcing of a bash shell script uses `PATH` to find the script file. The difference is only in the environment used: execution creates a new environment, which is discarded when the script finishes, and sourcing does not create one, running the script in the same process which sourced it.

It is desirable that the script be placed in a directory in `PATH`, making it easier to be found when sourced.

Currently I am sourcing it with something like
``` [bash]
. /nix/store/nbxjwa5vz6vgvwhxjvn909am5ly9payw-liquidprompt-unstable-2018-05-21/share/bash/plugins/liquidprompt/liquidprompt
```
which is not very user friendly and will change in the next rebuild if the source or any dependency changes.

If it can be found in `PATH`, it could be just:
``` [bash]
. liquidprompt
```

It does not need to be executable, though. That would be enough to prevent it from being executed instead of sourced.

Other distributions like Arch (AUR) installs it at `/usr/bin`.
