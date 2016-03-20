From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Sun, 20 Mar 2016 12:23:53 +0000
Message-ID: <14019.c198917449@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-198917449
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara ok, I found the cause but not yet a way to fix it.
`i18n.defaultLocale` being set to `en_US.UTF-8` seem to be the cause, if set to something else like `ja_JP.UTF-8`, `ctrl+space` is working.
There is a mention about the locale set to english and `ctrl+space` not working in the [archlinux wiki](https://wiki.archlinux.org/index.php/fcitx#Ctrl.2BSpace_fail_to_work_in_GTK_programs) but no real directions on a fix other than setting the env variables that are already set in NixOS.

A quick workaround would be to use a locale other than english.

I will update the issue as soon as I find a real fix.
