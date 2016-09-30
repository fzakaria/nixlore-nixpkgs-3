From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgrey: init at 1.36
Date: Fri, 30 Sep 2016 12:53:12 +0000
Message-ID: <18452.c250736806@nixpkgs.nixlore.dev>
In-Reply-To: <18452@nixpkgs.nixlore.dev>
References: <18452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18452#issuecomment-250736806
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, ownership of the data directory is eventually consistent, due to the `preStart` script, so that shouldn't be much of a problem here.

That leaves the issue of what happens if the uids are shuffled and another user ends up owning that data until postgrey is next executed. I think it's prudent to assume that dynamic uids can change between activations on the same system.
