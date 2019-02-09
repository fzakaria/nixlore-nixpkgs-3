From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant setup
Date: Sat, 09 Feb 2019 16:19:08 +0000
Message-ID: <55479.c462057490@nixpkgs.nixlore.dev>
In-Reply-To: <55479@nixpkgs.nixlore.dev>
References: <55479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55479#issuecomment-462057490
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might it be that I'm missing something in my config?

When running `curl 127.0.0.1:8123` from the host where hass is install, i get 
> INFO (MainThread) [homeassistant.components.http.view] Serving / to 127.0.0.1 (auth: False)
in the log, however, curl returns nothing.

Running `curl ip-server:8123` from another machine lead to a timeout with nothing in the log. There is no firewall on the host.

@dotlambda Side note: In order to debug my config, I tried `./hass --script check_config -c /var/lib/hass/` but `ERROR:homeassistant.util.package:Unable to install package colorlog==4.0.2: /nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2/bin/python3.7: No module named pip`

Should we add `colorlog` to the dependencies ?

EDIT: Missing https://github.com/NixOS/nixpkgs/blob/release-18.09/nixos/modules/services/misc/home-assistant.nix#L106, sorry!
