From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Sat, 04 Apr 2020 23:27:22 +0000
Message-ID: <84158.c609103733@nixpkgs.nixlore.dev>
In-Reply-To: <84158@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#issuecomment-609103733
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should've fixed. Seemed to be a problem that occurred with the default settings.

Tried booting it up with the default theme and it should work fine as long as the password issue is resolved for passwords (without bash-specific workarounds). I'll work on that when I'm able to work on the PR for an extended period of time.

The default theme also has a problem with the password prompt "bullets" which I think is probably due to the font not containing the character.
```
local.bullet_image = WriteText("•", palette.text.contrast);
```
