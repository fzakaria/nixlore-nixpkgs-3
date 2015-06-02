From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds antimony 0.8.0b CAD program
Date: Tue, 02 Jun 2015 07:08:54 +0000
Message-ID: <8094.c107833708@nixpkgs.nixlore.dev>
In-Reply-To: <8094@nixpkgs.nixlore.dev>
References: <8094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8094#issuecomment-107833708
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @bendlas 

Thanks for the feedback! I learned a lot looking at your package. Didn't know about `substituteAllInPlace` and that you could build in the `qt`-dir. It bothered me to have to add the `postInstall` to copy the binary. 

Funny thing you mentioned the version, [seems that 0.8.0b](https://github.com/mkeeter/antimony/releases/tag/0.8.0b) was released 6 hours ago :P 

~~So I was thinking I'd create a new package with the latest version and change the build dir to `qt`~~. 

Edit: I added [a new branch](https://github.com/rzetterberg/antimony-nixpkgs/tree/antimony-0.8.0b) of my standalone package which packages `0.8.0b`. I tried building it locally, seems to be no problems building and running. I removed some redundancy and used `qt` as build dir. Is there anything you think should be added before creating a new PR?
