From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS printing from the Internet not supported
Date: Wed, 30 Nov 2022 22:45:18 +0000
Message-ID: <27139.c1332832073@nixpkgs.nixlore.dev>
In-Reply-To: <27139@nixpkgs.nixlore.dev>
References: <27139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27139#issuecomment-1332832073
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #86013. The "Allow printing from the Internet" button does three things which are all now configurable:

1. `Listen localhost:631` -> `Listen 631` (`services.printing.listenAddresses = [ ":631" ];`)
2. `Browsing On` (`services.printing.browsing = true;`)
3. `Allow all` in `<Location />` (`services.printing.allowFrom = [ "all" ];`)
