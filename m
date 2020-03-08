From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Sun, 08 Mar 2020 23:56:13 +0000
Message-ID: <81327.c596268103@nixpkgs.nixlore.dev>
In-Reply-To: <81327@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#issuecomment-596268103
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also noticed this in journalctl:
> 
> ```
> Unknown key name 'ConditionPathExists' in section 'Service', ignoring.
> ```

Yeah, this should be `unitConfig.ConditionPathExists`. Adressed in https://github.com/NixOS/nixpkgs/pull/82080, PTAL.

Also, please let me know if you're fine with the hardcoding of `tty1` for now, or how you want to see it changed.
