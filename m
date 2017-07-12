From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Wed, 12 Jul 2017 11:58:23 +0000
Message-ID: <27224.c314747482@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-314747482
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Simply installing 'breeze-icons' does not give kmail icons.
> 
> 'qt5ct' on lumina tells me 'The QT_QPA_PLATFORMTHEME environment variable is not set correctly'.

Yes, there is some special value you must set for `QT_QPA_PLATFORMTHEME` to have `qt5ct` work correctly. I don't remember the magic word, but it is in the documentation on the `qt5ct` homepage.

I am going to try to track down this error, 

> But most importantly, without the rest of kde, the maildir does not work. Probably other mail plugins also do not work.
> 
> One of the errors is "Error loading KCM plugin "kcm_kmail" "The shared library was not found."

assuming for the moment that the missing icons are not related to this problem, because I have gotten that error before, yet I see all the icons!
