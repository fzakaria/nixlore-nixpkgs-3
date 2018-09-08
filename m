From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: make lightdm the default
Date: Sat, 08 Sep 2018 20:28:35 +0000
Message-ID: <30890.c419670755@nixpkgs.nixlore.dev>
In-Reply-To: <30890@nixpkgs.nixlore.dev>
References: <30890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-419670755
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can somebody explain what was the problem with `slim` exactly? I've read #12690 but still don't have an idea. What is the problem with "unmaintained"? Emacs and TeX have packages everybody uses that didn't change in the last 20 years. Are there any open bugs that prevent `slim` from being the default?

Anyway, immediately after rebooting into a system with `auto` display manager and this patchset applied I get two issues:

- `lightdm` runs two processes three threads each just to make `auto` login work (`slim` had 1 of each), both stay running after `.xsession` script gets executed. That's a bit too much. I run NixOS with X11 on systems with very low RAM, and this is really bad.

- Normally I `exec xmonad` at the end of `.xsession`. With `lightdm` exiting `xmonad` brings the system into an unusable state, `lightdm` just keeps running, showing its background window as if nothing happened, and you have to login in another tty and restart `display-manager` manually to get anything done.

TBH, I'd just revert this and followups. But if you really want this clearly-non-light-dm thing be the default can we at least get `slim` for `auto` at the very least?
