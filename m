From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Sun, 13 Jan 2019 01:17:47 +0000
Message-ID: <14168.c453793906@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-453793906
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, where was that "solution" link supposed to point? I don't understand how `multiple-outputs.sh` could be related to this issue. Did you mean https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-422948774?

I was glancing through [`gsd-backlight.c`](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/blob/master/plugins/power/gsd-backlight.c#L353) and noticed there's a feature intended for testing that seems like it would be an easy workaround for this.

I think these two steps should fix the observed symptom:

- wrap libexec/gsd-power to set `GSD_BACKLIGHT_HELPER=/run/wrappers/bin/gsd-backlight-helper`, and
- set the NixOS option `security.wrappers.gsd-backlight-helper.source = "${gnome-settings-daemon}/libexec/gsd-backlight-helper";`

This bypasses polkit, which means there's no security policy preventing someone on an inactive console from setting the backlight brightness.

How silly is this approach? I haven't actually tried it yet; should I bother?
