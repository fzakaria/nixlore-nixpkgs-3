From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev service: generate hwdb database from all udev packages
Date: Mon, 01 Feb 2016 12:09:59 +0000
Message-ID: <12724.c177942117@nixpkgs.nixlore.dev>
In-Reply-To: <12724@nixpkgs.nixlore.dev>
References: <12724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12724#issuecomment-177942117
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see now. Indeed, there is some value in generating cache files on boot then, but I can't see how to do this easily in this case (we now can have multiple dependencies), while also switching to new hwdb on a NixOS switch without a reboot or a manual regeneration.

A quick question: we may want to drop this make flag, but this would be a mass rebuild. I have just pushed (mass-rebuildy) `fontconfig` updates to staging and Hydra has not yet evaluated them -- maybe quickly throw the patch on a departing train?
