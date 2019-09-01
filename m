From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/system-config-printer: init
Date: Sun, 01 Sep 2019 22:37:04 +0000
Message-ID: <67585.c526959271@nixpkgs.nixlore.dev>
In-Reply-To: <67585@nixpkgs.nixlore.dev>
References: <67585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67585#issuecomment-526959271
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @jtojnar.

I'm realizing that this can either be used as a service or directly as the program (introducing the `system-config-printer` executable and xdg-autostart in the environment)

Should I map the options like
* `programs.system-config-printer.enable`
* `services.system-config-printer.enable`

Where `programs` enables the service and introduces it into `environment.systemPackages`?
Or perhaps it's as a `service` but with an `enableGui` option.
