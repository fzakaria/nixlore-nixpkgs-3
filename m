From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Service should not fail when no renewal is necessary
Date: Wed, 11 Apr 2018 05:46:55 +0000
Message-ID: <38689.c380334647@nixpkgs.nixlore.dev>
In-Reply-To: <38689@nixpkgs.nixlore.dev>
References: <38689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38689#issuecomment-380334647
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had time to write a PR to do this, but this is probably doable using [`SuccessExitStatus`](https://www.freedesktop.org/software/systemd/man/systemd.service.html#SuccessExitStatus=) to set an exit status of 1 as successful, along with some combination of `$EXIT_CODE` / `$EXIT_STATUS` that systemd sets for you (see [here](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStopPost=)).

For more info on the environment variables, see [here](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#%24EXIT_CODE).
