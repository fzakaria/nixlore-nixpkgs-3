From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant setup
Date: Sat, 09 Feb 2019 18:47:53 +0000
Message-ID: <55479.c462069256@nixpkgs.nixlore.dev>
In-Reply-To: <55479@nixpkgs.nixlore.dev>
References: <55479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55479#issuecomment-462069256
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to use the `check_config` script to test the generated config. I'm using `/nix/store/<hash>-python3-3.7.2/bin/python3.7 /nix/store/<hash>-homeassistant-0.86.4/bin/hass --script check_config -c /var/lib/hass/`

The `hass` executable is a wrapper around `.hass-wrapped` written in bash. Good luck interpreting that as Python. What you'll want to do to use `check_config` is `nix-shell -E`. I do not currently have time to look into it.
