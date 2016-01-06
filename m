From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput synaptics like configuration support
Date: Wed, 06 Jan 2016 11:15:55 +0000
Message-ID: <9920.c169300436@nixpkgs.nixlore.dev>
In-Reply-To: <9920@nixpkgs.nixlore.dev>
References: <9920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9920#issuecomment-169300436
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we should strive to abstract away whether you're using synaptics or libinput and whether you're using X or something else. For example, we have `services.xserver.synaptics.accelFactor` and now you add `services.xserver.libinput.accelSpeed`. I'd imagine that instead we should have, for example, `hardware.touchpad.accelSomething` that would be shared, and `hardware.touchpad.driver = "libinput";`.
