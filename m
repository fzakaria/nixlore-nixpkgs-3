From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Tue, 05 Sep 2017 19:45:37 +0000
Message-ID: <28987.c327282765@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327282765
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `nscd.service` needs to be ordered before dbus-daemon?

Or do we somehow end up with a dependency cycle of nss-systemd inside the nscd process trying to talk to something else over dbus? Would be interesting to see an strace of nscd as well.
