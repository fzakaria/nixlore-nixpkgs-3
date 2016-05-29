From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen dies when ssh connection closes
Date: Sun, 29 May 2016 09:25:18 +0000
Message-ID: <15798.c222351070@nixpkgs.nixlore.dev>
In-Reply-To: <15798@nixpkgs.nixlore.dev>
References: <15798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15798#issuecomment-222351070
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of systemd-230 which kills all processes when a session ends.
You need to use user services or a new command to mark a process that
should live past the kill barrier.

On Sun, May 29, 2016, 2:05 AM Daniel Frank notifications@github.com wrote:

> Issue description
> 
> I'm used to running background programs in screen, however I just noticed
> that screen dies or is killed(?) when I log out and the ssh connection
> terminates.
> Steps to reproduce
> 1. Log into a system as a regular user through ssh
> 2. Open a new screen and enter something so you can recognize the
>    session: screen
> 3. Hit CTRL+a, d to detach the session
> 4. Check if screen is still running: screen -ls
> 5. Disconnect or logout from the ssh connection. If you're using a
>    ControlMaster connection, the background ssh process needs to be terminated.
> 6. Log into the system again
> 7. Check if screen is still running (it will be gone): screen -ls
> 
> Technical details
> - System: 16.09pre84211.d231cdf (Flounder)
> - Nix version: nix-env (Nix) 1.11.2
> - Nixpkgs version: "16.09pre84211.d231cdf"
> 
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/15798, or mute the thread
> https://github.com/notifications/unsubscribe/ABsO_aV1XSdRRYoUw6iZF3CC8xTiwI1Mks5qGVbpgaJpZM4IpP08
> .
