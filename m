From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Tue, 17 May 2016 10:24:39 +0000
Message-ID: <14789.c219678279@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-219678279
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I am not 100% sure, but that's likely. The sanity checks should still be added. I would be happy if those sanity checks are there in combination with the fix for #14999. 

In fact, before rebooting there should be some checks that some kernel files actually exist and have a reasonable size (pick some useful lower bound according to your own insight). I know that on some operating systems in certain circumstances (for example with hardware RAID) there are lies about which files actually exist, even though in theory this issues should never occur. 

So, from an engineering point of view, I would love to see some additional stat calls too. You could split this off as a separate feature request.
