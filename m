From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: provide default console_cmd for slim
Date: Sun, 05 Jul 2015 03:41:35 +0000
Message-ID: <8642.c118575026@nixpkgs.nixlore.dev>
In-Reply-To: <8642@nixpkgs.nixlore.dev>
References: <8642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8642#issuecomment-118575026
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ an alternative to using `login -p` to preserve `DISPLAY` would be to add this to `environment.extraInit`:

```
export DISPLAY="$(systemctl --user show-environment | ${pkgs.gnused}/bin/sed 's/^DISPLAY=\(.*\)/\1/; t; d')"
```

(cribbed from `nixos/modules/programs/ssh.nix`)

... but I'm not sure. I don't have much experience in this particular area, so I'd certainly appreciate it if someone else would chime in. All examples I've seen online use `/bin/login` instead of `/bin/login -p`, and even the docs for `login` suggest `-p` is specifically "Used by getty(8) to tell login not to destroy the environment." So I'm hesitant to use `-p`.

I suppose we could just punt on it for now, though. I would think it would be ideal, however, if one wouldn't need to guess at the correct `DISPLAY` variable.
