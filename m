From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Wed, 26 Jul 2023 20:22:07 +0000
Message-ID: <26722.c1652439663@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1652439663
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can (still) confirm that it works, and that this issue can likely be closed.

I’m not using it, though, it increases my laptop boot time (from grub to X) from 9s to 17s. Yes, these numbers are amazing to what we had around 2000, but still :-)

Also there is unfortunately still flicker, and the status messages from systemd are printed in normal text mode. But flicker-free boot is a topic for a different issue… :-)

(Ok, after adding `boot.kernelParams = [ "quiet" "udev.log_level=3" ];` there is no more messages in text mode, which is a bit prettier. Maybe I’ll live with the few extra seconds for loading the plymouth theme or whatever is happening.)
