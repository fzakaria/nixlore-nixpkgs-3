From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm_sensors: add fancontrol module
Date: Wed, 16 Oct 2019 17:49:37 +0000
Message-ID: <70933.c542816612@nixpkgs.nixlore.dev>
In-Reply-To: <70933@nixpkgs.nixlore.dev>
References: <70933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70933#issuecomment-542816612
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i merged our work [here](https://github.com/Evils-Devils/nixpkgs/commit/5829a0ad9f5b65562d01c38c8fb594208b2df250).

defaulting to null will result in an explicit failure if no config is given
and if the config is empty, starting the service will fail with:
 "Some mandatory settings missing, please check your config file!"

enable will now show as "whether to enable software fan control"
systemd will now say "Started software fan control."

i'm not sure about the `after = ["lm_sensors.service" ];` line, there is no such module
i'd also love a way to make the man pages available to the user since we're referring to them...
