From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Tue, 18 Sep 2018 18:11:00 +0000
Message-ID: <32045.c422493480@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-422493480
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 

Hi Ben,

 

I didn't know, that we have an wiki article about LIRC

 

I never stopped lircd, but now I see the problem. RuntimeDirectory removes the folder, when lircd is stopped.

Could you please add

  RuntimeDirectoryPreserve = true;

into serviceConfig and retest it.

 

RuntimeDirectory is needed to get access rights on /run/lirc for lirc:lirc.

 

Best regards

Christian

Gesendet: Dienstag, 18. September 2018 um 04:29 Uhr
Von: "Ben Wolsieffer" <notifications@github.com>
An: NixOS/nixpkgs <nixpkgs@noreply.github.com>
Cc: "Christian Kögler" <ck3d@gmx.de>, Author <author@noreply.github.com>
Betreff: Re: [NixOS/nixpkgs] initial NixOS module for LIRC (#32045)

Thanks for this - I was just about to write my own version of it when I saw this PR. Someone should update https://nixos.wiki/wiki/LIRC

Did you test this thoroughly? For me the RuntimeDirectory option seems to cause the socket to be deleted when the service starts. It allows one connection but then stops working because the socket no longer exists. Changing the RuntimeDirectory fixes it. We can probably just drop that option altogether.

—
You are receiving this because you authored the thread.
Reply to this email directly, view it on GitHub, or mute the thread.
