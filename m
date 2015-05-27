From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reconnect to machine after hibernation in a test
Date: Wed, 27 May 2015 12:03:40 +0000
Message-ID: <8005.c105885411@nixpkgs.nixlore.dev>
In-Reply-To: <8005@nixpkgs.nixlore.dev>
References: <8005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8005#issuecomment-105885411
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks there's rather some problem with hibernation -- `powerManagement.resumeCommands` are not executed after the resume at all (tested by trying to write to /dev/kmsg), and so do commands after `systemctl hibernate` in daemonized scripts. Sadly I don't have time to further investigate this now; will look at this later in June.
