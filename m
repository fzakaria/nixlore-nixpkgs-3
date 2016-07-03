From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add system-wise kbd search path
Date: Sun, 03 Jul 2016 00:36:16 +0000
Message-ID: <16642.c230128843@nixpkgs.nixlore.dev>
In-Reply-To: <16642@nixpkgs.nixlore.dev>
References: <16642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16642#issuecomment-230128843
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New changeset:
1. Use `/etc/kbd` as the system-wise location for `kbd` resources;
2. Add `i18n.consolePackages` to populate it;
3. Set current pre-installed keymaps (dvorak and neo) as default for `i18n.consolePackages` for backwards compatibility. When one sets this new option it's expected from her to also add needed layouts.

Tested with `terminus_font` in a VM.

EDIT: an example:

```
  i18n.consolePackages = [ pkgs.terminus_font ];
  i18n.consoleFont = "ter-v20n";
```
