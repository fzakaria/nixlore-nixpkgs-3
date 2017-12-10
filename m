From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Sun, 10 Dec 2017 19:43:58 +0000
Message-ID: <31540.c350576038@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-350576038
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `ProtectKernelModules` to `no` and no more errors.
`systemd.services."systemd-timesyncd".serviceConfig.ProtectKernelModules = "no";`
But i don't know why. Bug? Or not?
I have this error only on laptop. On server i haven't.
