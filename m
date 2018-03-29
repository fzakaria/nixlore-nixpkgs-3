From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: Adds missing depdency `sip`
Date: Thu, 29 Mar 2018 13:59:17 +0000
Message-ID: <37907.c377244039@nixpkgs.nixlore.dev>
In-Reply-To: <37907@nixpkgs.nixlore.dev>
References: <37907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37907#issuecomment-377244039
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @bkchr the 17.09 had the same situation. The deal is - while its possible to add the printer via CUPS inteface, its done via PPD, so basically the hplip is dead without this. I need yet to test if this actually fixes it or there are additional stuff missing.

Obviously "hp-doctor" will be broken by the very design of NixOS, however if hplip-gui starts and capable to add/detect consequences with printer/scanner/fax we are fine.

I also noted that:
1) printer will refuse to print any "custom paper", which is available through GIMP menu for example.
2) GIMP preview creates HUGE offset fields on some paper formats, however they are not printed
3) Qt-based applications, such as Okular refuse to accept some paper types - which is very similar to this: https://forum.kde.org/viewtopic.php?f=289&t=136325
