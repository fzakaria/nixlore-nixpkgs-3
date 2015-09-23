From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox VMs cause hard lockups with linux 3.18(?)
Date: Wed, 23 Sep 2015 09:36:15 +0000
Message-ID: <9912.c142545867@nixpkgs.nixlore.dev>
In-Reply-To: <9912@nixpkgs.nixlore.dev>
References: <9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9912#issuecomment-142545867
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of trial and error I found out that with `nvidiaLegacy304`, I needed to use `linuxPackages_3_14`, and `linuxPackages_4_1` for the regular `nvidia` driver. After that no lock-ups anymore (3d acceleration still does not work on my boxes with nvidia cards, but I don't strictly need that right now). I am not sure my problem is related to this issue though.
