From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Fri, 05 Dec 2014 15:26:46 +0000
Message-ID: <5194.c65804699@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65804699
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not how it works. First the system-wide `fonts.conf` is loaded. That sets some font directories and a few other things and then it loads the system `conf.d`. After that, it loads the user configuration. Fontconfig considers the user configuration to be the union of the user's `fonts.conf` and `conf.d`. It's necessary for desktop environment users who want to use their control panel to manage font settings (the DE will write those to the user `fonts.conf`). For some reason (maybe @vcunat can explain?) since the fontconfig upgrade, we have been [deleting](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/fontconfig/default.nix#L75) the part of the upstream configuration that loads the user's `fonts.conf`.
