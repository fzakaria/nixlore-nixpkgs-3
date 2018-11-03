From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sat, 03 Nov 2018 18:17:35 +0000
Message-ID: <49415.c435609607@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-435609607
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding the `Requires=` from timer to service (as described in the systemd link), with my script I can now reproduce the issue of the old `ExecStart` line running still after deploy within < 10 deploys on average (so in around < 2 minutes).

My script does nothing special, just adding more `-ui`s as described above and checking whether they are reflected in `ps`; and that in a loop, printing after how many nixops deploys the change didn't get reflected.
