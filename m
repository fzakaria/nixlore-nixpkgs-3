From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm_sensors: add fancontrol module
Date: Tue, 15 Oct 2019 16:33:37 +0000
Message-ID: <70933.c542299439@nixpkgs.nixlore.dev>
In-Reply-To: <70933@nixpkgs.nixlore.dev>
References: <70933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70933#issuecomment-542299439
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aside from mine being in config.hardware and linking to pwmconfig's man page (as suggested in #69398), explicitly mentioning the need for config in the mkEnableOption (the process of setting up fancontrol is too much yak shaving to not have that in there IMO) and being in services/hardware,
yours looks more polished (i was considering writing a test for this to learn about them xD)
i'm also not sure the default value for config couldn't be `buildins.readFile /etc/fancontrol` since that's where pwmconfig defaults to... (though i agree it shouldn't do that in nixos)
