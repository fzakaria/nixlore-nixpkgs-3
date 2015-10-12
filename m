From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions on how to set a user shell correctly
Date: Mon, 12 Oct 2015 14:00:19 +0000
Message-ID: <9872.c147407280@nixpkgs.nixlore.dev>
In-Reply-To: <9872@nixpkgs.nixlore.dev>
References: <9872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9872#issuecomment-147407280
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a shell type would make sense?

Nope. Not a type, please. But maybe something like

```
users.defaultUserShell = pkgs.bash;
```

should translate to the appropriate `current-systems/sw` path, which would enable us to set `fish`, `zsh` etc as default shell as simple as changing a variable.
