From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Sun, 20 Oct 2013 13:11:43 +0000
Message-ID: <1090.c26672739@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26672739
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Why do you extract "family" and "capabilities" from the plugins and then append that info back into the plugin? Or did I misunderstand that code? I saw a few "sh: sed: command not found" in the build log. Related?

Because we wrap plugins, `munin-node-configure` inspecs plugin files for magic markers, so I extract them from original file and place them into the wrappers.
- I think it is better to wrap the plugins when building the munin package instead of doing it in the nixos module. IMHO, the nixos module should just copy plugins to munin-available-plugins. The way it looks now, munin package is "incomplete" as it depends on nixos module to fix its plugins.

I'm quite happy how it works now, since when someone later adds `munin-cron.extraPlugins`, those will be wrapped in the same way. Also, we wrap with some NixOS specific PATHs. I'm fine if someone decides to tackle this sometime later.
- Your pull includes "add ike: IPSec client". Is that intentional?

Bleh, I removed all other things you have noticed and squashed commits and force pushed. Ready for review!
