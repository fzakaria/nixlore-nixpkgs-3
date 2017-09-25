From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix the automatic override for networking.nameservers when services.bind is enabled.
Date: Mon, 25 Sep 2017 20:38:35 +0000
Message-ID: <29503.c332005028@nixpkgs.nixlore.dev>
In-Reply-To: <29503@nixpkgs.nixlore.dev>
References: <29503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503#issuecomment-332005028
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, please don't take my change to a different PR as a way to avoid the review process. On the contrary. I closed the old one because I messed it up. Then, I linked both to each other for continuity. Apologies for causing the confusion.

I took your remarks of not breaking existing setups to heart and removed the assertion. That would have broken your situation and forced you to comment out the `nameservers` attribute.

I then changed the way Nixos handles Bind to do it identical to Dnsmasq. That leaves existing installations intact while lets me run Bind in a master-only role.

Please read this patch again to check whether it would break your situation.
