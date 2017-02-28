From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two wpa_supplicant option sets?
Date: Tue, 28 Feb 2017 11:03:30 +0000
Message-ID: <22401.c283010171@nixpkgs.nixlore.dev>
In-Reply-To: <22401@nixpkgs.nixlore.dev>
References: <22401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22401#issuecomment-283010171
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch, in that case, could you maybe help me debugging it, please?

What _should_ happen is that:
1. on suspend, the `<device>` should be removed (by some logic); however, `udev` should not remove the `supplicant-<device>.service` directly, there is no `udev` rule for `REMOVE`.
2. instead, the `supplicant-<device>.service` `BindsTo` the `...-<device>.device`, and so the `supplicant-<device>.service` should be killed by `systemd`.
3. on resume, `udev` should ask `systemd` to bring up the `supplicant-<device>.service` as it adds a `Wants` from the `...-<device>.device` to the `supplicant-<device>.service`; that is what the `udev` `ADD` rule is for.

Now, obviously something goes wrong somewhere. Could you maybe help me figuring out what it could be?

My first guess would be that somehow 2. and 3. are not executed in strict order. Could you maybe play around with adding something like a `udev` `REMOVE` rule with `RUN=systemctl stop supplicant-<device>.service`? Or, `powerManagement.resumeCommands = systemctl try-restart supplicant-<device>.service`? At least that's what seems to work in the `wpa_supplicant.nix` module. Or or course anything else that you might think of! ;)

Your help would be highly appreciated!
