From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePass does not work with TLSv1.2
Date: Fri, 02 Feb 2018 14:50:37 +0000
Message-ID: <31859.c362606866@nixpkgs.nixlore.dev>
In-Reply-To: <31859@nixpkgs.nixlore.dev>
References: <31859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31859#issuecomment-362606866
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for handling this issue. I can confirm that the change fixes the TLSv1.2 issue.

Unfortunately, synchronization via HTTP still doesn't work, but that seems to be an upstream issue with Mono 5.4 which I also see on Arch Linux. I'm going to report that there and hopefully it will be fixed in a future version of KeePass or Mono.

Edit: The issue doesn't occur with Mono 5.8, so we should upgrade KeePass to that once someone adds `mono58` :)
