From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Mon, 05 Feb 2018 17:32:36 +0000
Message-ID: <34467.c363158805@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-363158805
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently found out about the proper use of `VISUAL` and `EDITOR`, [my source](https://unix.stackexchange.com/a/334022).

Ranger's always just used `EDITOR` as the user's preferred editor. This behavior would be inconvenient for someone who's doing "the right thing." I updated ranger to prefer `VISUAL` over `EDITOR` and tried to keep the change backwards compatible, I missed the case where `VISUAL`'s configured but `EDITOR` is not, so the latest release is technically not backwards compatible but the next one will be.

Technically `emacs -nw` would fit in `VISUAL` not `EDITOR` and emacs's gui mode fits neither. Whether anyone cares is another issue.
I'd hoped NixOS could resolve this misuse because the config is declarative so it could easily define `VISUAL` instead and every program (Are there many?) that relies exclusively on `EDITOR` could be fairly easily patched in nixpkgs.
