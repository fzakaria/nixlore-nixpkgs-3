From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Sun, 18 Nov 2018 16:20:27 +0000
Message-ID: <50455.c439704912@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-439704912
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp I'm seeing this issue on `nixos-18.09` as well. Could you try, if running

```bash
SSH_AUTH_SOCK="/run/user/$(id -u)/ssh-agent" ssh-add
```

helps? I have the suspicion, that it has something to do with unset `$XDG_RUNTIME_DIR` variable, as the [shell code responsible for setting `$SSH_AUTH_SOCK`](https://github.com/NixOS/nixpkgs/blob/release-18.09/nixos/modules/programs/ssh.nix#L246) is

```bash
if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
  export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent"
fi
```

So could you also check, if `$XDG_RUNTIME_DIR` is unset?
