From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre breaks kde 5 on unstable
Date: Fri, 17 Jun 2016 10:11:09 +0000
Message-ID: <16278.c226732725@nixpkgs.nixlore.dev>
In-Reply-To: <16278@nixpkgs.nixlore.dev>
References: <16278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16278#issuecomment-226732725
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not being clearer, entered user password on sddm, clicked on login.
The password area will turn gray (as in, disabled), and sddm will stop responding.

Waiting led to no changes, but going to tty and back again gave me a black screen with a working pointer. I had nothing to click on.
kwin (?) keyboard events was not handled (alt+f2 for example).

The solution was to restart the display manager. (systemctl restart display-manager).

I found the following line in the log, which shows that sddm is trying to load kde and it crashes:
`xsession[7207]: *** Error in `/nix/store/5g18bmszqcxlp0lhs6iyfffxcyxmrngh-plasma-workspace-5.6.4/bin/ksplashqml': malloc(): memory corruption: 0x000000000124e420 ***`

Removing 'calibre' and rebuilding solved the problem, adding 'calibre' again and rebuilding reintroduced the problem.
Removing cache folders made no difference.
