From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd stuck at tty-ask-password-agent
Date: Thu, 08 May 2014 23:03:26 +0000
Message-ID: <2584.c42616894@nixpkgs.nixlore.dev>
In-Reply-To: <2584@nixpkgs.nixlore.dev>
References: <2584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2584#issuecomment-42616894
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks I've seem to have solved it. Ssh was started, but its pid wasn't in
/run. It's like systemd thought it stopped it, but it kept running. So the
next time systemd tried to restart it, it hanged. Had to write the pid by
hand. Thanks a lot.

On Fri, May 9, 2014 at 1:00 AM, Eelco Dolstra notifications@github.comwrote:

> The presence of systemd-tty-ask-password-agent means nothing - systemctl
> always starts it to handle any password queries that might come up. There
> probably is some systemd service that hangs or is waiting for some device
> dependency to appear. To see which, run systemctl list-jobs.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2584#issuecomment-42616675
> .

## 

www.debian.org - The Universal Operating System
