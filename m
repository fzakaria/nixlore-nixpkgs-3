From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Sun, 19 Apr 2020 10:29:16 +0000
Message-ID: <84330.r396001229@nixpkgs.nixlore.dev>
In-Reply-To: <84330@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#pullrequestreview-396001229
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good: I can log in, `startx` works, the environment seems ok.
There is only one issue I noticed: the warning about aliases (only `ls` for me) beign ignored because they would override a xonsh built-in alias. I'm not sure which option between ignoring with `--suppress-skip-message` or overwriting with `--overwrite-alias` is better but the warning is pretty annoying if you are using this as your daily shell.
