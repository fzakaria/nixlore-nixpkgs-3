From: "mighty-spirit" <mighty-spirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fan on Thinkpad x270 often locks at maximum speed after resume from suspend
Date: Sat, 21 Sep 2024 22:00:49 +0000
Message-ID: <43517.c2365334861@nixpkgs.nixlore.dev>
In-Reply-To: <43517@nixpkgs.nixlore.dev>
References: <43517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43517#issuecomment-2365334861
X-GitHub-Login: mighty-spirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, `thinkpad x1 carbon 20FC 4 gen on latest bios 1.56 from Dec 2022` here.

Every time I resumed from suspend on battery power, I had the fan locked on maximum speed. This was happening regularly, but it never occured on AC power, only on battery.

In my case I discovered `tlp` to be the issue. When I disabled it, there was no fan noise after resume from suspend at all.

So I started to play with my `tlp` settings and found out, that for some reason, I had `services.tlp.settings.TLP_PERSISTENT_DEFAULT` set to `1`. When I put it back to its default `0`, fan now does spin just a little bit after resume, but then it stops and goes silent, which might correspond to a normal expected behavior. No max-speed spinning without end anymore.
