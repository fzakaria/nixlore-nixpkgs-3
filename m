From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two wpa_supplicant option sets?
Date: Tue, 28 Feb 2017 00:42:12 +0000
Message-ID: <22401.c282904808@nixpkgs.nixlore.dev>
In-Reply-To: <22401@nixpkgs.nixlore.dev>
References: <22401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22401#issuecomment-282904808
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there seems to be an unresolved issue with supplicants that are configured in supplicant not restarting properly after a suspend-resume cycle

Can confirm.
Have to execute `sudo systemctl restart supplicant-wlp3s0.service` after every wakeup from standby.
