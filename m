From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager-applet does not prompt for wifi passphrase when selecting a new network
Date: Wed, 18 Apr 2018 01:15:16 +0000
Message-ID: <38967.c382211628@nixpkgs.nixlore.dev>
In-Reply-To: <38967@nixpkgs.nixlore.dev>
References: <38967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38967#issuecomment-382211628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, you can just use `break nma_wifi_dialog_new` and it will find the correct function. After removing the `libsecret` patch, I verified that the function never gets called – at least the breakpoint does not seem to get triggered.
