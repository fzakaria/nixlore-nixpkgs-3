From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud update: General error: 1 no such table: oc_appconfig
Date: Sat, 24 Aug 2019 17:31:12 +0000
Message-ID: <67323.c524567850@nixpkgs.nixlore.dev>
In-Reply-To: <67323@nixpkgs.nixlore.dev>
References: <67323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67323#issuecomment-524567850
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I just had a closer look at the isntaller's code and the NixOS module, to track down the actual issue I have the following questions:

* Which tables exist in your Nextcloud database? (`oc_appconfig` isn't something new, so I doubt that this is due to a broken migration currently)
* Which tableprefix is set? (if left empty or not declared, `oc_` is used by Nextcloud)
* Is it possible to give some more information about the stuff in `/var/lib/nextcloud/config/{,override.}config.php`? (Without secrets etc. of course)
