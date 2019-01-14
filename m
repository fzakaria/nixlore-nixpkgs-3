From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] nixos tests often fails due to timeouts, blocking channel updates
Date: Mon, 14 Jan 2019 17:55:34 +0000
Message-ID: <53935.c454099310@nixpkgs.nixlore.dev>
In-Reply-To: <53935@nixpkgs.nixlore.dev>
References: <53935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53935#issuecomment-454099310
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, AFAIUI the issue would still be present, but disabling the use of that serial console for tests would hide the fact. There's probably *something* in the kernel or during our boot process that races against the serial console being activated. Hopefully only that console is affected, but maybe there's a more general issue here? (Those are assumptions, no hard facts other than hvc1 not showing up.)
