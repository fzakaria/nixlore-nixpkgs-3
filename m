From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trackpoint stops working sporadically on Lenovo X1 Carbon
Date: Sun, 18 Nov 2018 09:23:35 +0000
Message-ID: <19022.c439678867@nixpkgs.nixlore.dev>
In-Reply-To: <19022@nixpkgs.nixlore.dev>
References: <19022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19022#issuecomment-439678867
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used to happen for me intermittently on 18.03 without a clear cause, now happens *more often* on 18.09. Almost always either during a `nixos-rebuild switch` (between the `setting up /etc` and `reloading user units for sddm` steps), or after resuming from suspension; either immediately upon resumption, or right after login.

The workaround described above sometimes works, but most of the time `modprobe -rv psmouse` just hangs (running it again in another terminal yields something like `Device/resource is busy`) and I need to close the lid and reopen it again, then re-run the workaround commands to fix my mouse.

Model: Thinkpad x270. Not sure if there's something specific to SDDM here.
