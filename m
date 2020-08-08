From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Sat, 08 Aug 2020 05:36:22 +0000
Message-ID: <86601.c670827713@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-670827713
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of recently my [emoji fontconfig](https://github.com/hpfr/system/tree/master/profiles/user/fontconfig/files/conf.d) broke. Every space character was replaced with large gaps, numbers were replaced with emoji numbers, and alacritty went a bit insane (left window launched pre-rebuild):
![2020-08-08-00-18-35-screenshot](https://user-images.githubusercontent.com/44043764/89703046-c79cd300-d90c-11ea-93e5-ac90b17b8af8.png)

I use [`69-emoji.conf`](https://github.com/stove-panini/fontconfig-emoji/blob/master/69-emoji.conf) from the fontconfig-emoji repo alongside [some logic](https://github.com/hpfr/system/blob/c66ada427ac47f4042b304fddbe429b55d341b2e/profiles/user/fontconfig/files/conf.d/75-joypixels.conf#L14-L48) from another emoji override file I found at some point. I'm guessing some of it is redundant, but fontconfig is hard to parse. Anyway, it doesn't work anymore. I had to disable the weakly-bound aliases for serif, sans-serif, and monospace to prefer emoji, and I also had to disable some [match append rules](https://github.com/hpfr/system/blob/c66ada427ac47f4042b304fddbe429b55d341b2e/profiles/user/fontconfig/files/conf.d/75-joypixels.conf#L23-L48).

Commenting out those rules fixed the issue, but I'm left with numbers replaced occasionally with emoji as @cole-h mentions.

Using the system-wide option instead of home-manager works as you describe @cole-h, but it's a bit strange, no? Why should this have to be system-wide? In any case, big thanks for following up with the solution. Fontconfig is a strange beast.
