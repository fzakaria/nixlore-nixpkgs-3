From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mba6x_bl: init at 2016-02-12
Date: Sun, 06 Mar 2016 19:22:44 +0000
Message-ID: <13688.c192967310@nixpkgs.nixlore.dev>
In-Reply-To: <13688@nixpkgs.nixlore.dev>
References: <13688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13688#issuecomment-192967310
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka Thanks for your feedback. I will add fixes soon.

I don't know if it can be justified to make it a module. The driver can be loaded by users by setting `boot.extraModulePackages = [ kernel.mba6x_bl ];` in their config file. I feel it is nicer for a module to do this. The workaround was easily added as a systemd unit to the module, making it work as expected without exposing this to the user.
