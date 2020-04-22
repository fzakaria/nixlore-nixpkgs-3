From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: "Save as Admin" broken
Date: Wed, 22 Apr 2020 12:33:29 +0000
Message-ID: <49643.c617751227@nixpkgs.nixlore.dev>
In-Reply-To: <49643@nixpkgs.nixlore.dev>
References: <49643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49643#issuecomment-617751227
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around it using the below activation script. This is ugly af but at least it works (for me).

The reason vscode does not find `pkexec` or `kdesudo` is that vscode uses an npm package called `sudo-prompt` which uses absolute paths to find the commands. See [this line](https://github.com/jorangreef/sudo-prompt/blob/3bfa62163b59e45111436c695ee8e7e2befbe310/index.js#L202).

Also, after the sudo password is entered, `/bin/bash` is used to execute

    /nix/store/[...]-vscode-[...]/lib/vscode/bin/code --file-write "/tmp/code-elevated-[...]" "/path/to/file"

So not only does `pkexec` or `kdesudo` have to be present in global space but also does `bash`.

So the following activation script creates symlinks for:

- `/usr/bin/pkexec` to `/run/wrappers/bin/pkexec`
- `/bin/bash` to `/run/current-system/sw/bin/bash`

```
system.activationScripts = {
    fixVsCodeWriteAsSudo = {
      text = ''
        mkdir -m 0755 -p /bin
        # HACK: Get path dynamically
        ln -sf "/run/current-system/sw/bin/bash" /bin/.bash.tmp
        mv /bin/.bash.tmp /bin/bash # atomically replace it
        # HACK: Get path dynamically
        ln -sf "/run/wrappers/bin/pkexec" /usr/bin/.pkexec.tmp
        mv /usr/bin/.pkexec.tmp /usr/bin/pkexec # atomically replace it
      '';
      deps = [];
    };
  };
```

I'm using NixOS for two days so this workaround might not be the optimal. For example, I'd like to get the path to `pkexec` and `bash` dynamically instead of relying on these fixed paths but at the moment I have no idea how I can do that.
