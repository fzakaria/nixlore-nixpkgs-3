From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Tue, 18 Feb 2014 17:50:53 +0000
Message-ID: <1076.c35412309@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-35412309
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of hashing of the username :)

On Tue, Feb 18, 2014 at 6:29 PM, Eelco Dolstra notifications@github.comwrote:

> Of course we can fix it for the specific case of the Hydra module, but in
> general we cannot rely on having a globally unique registry of uids (i.e.
> ids.nix). (In fact, given that there are only 1000 system uids, we would
> soon run out of uids...)
> 
> In any case, it's a regression, since it breaks NixOS configs that specify
> users without a uid. Of course, we could just write in the release notes
> that people have to look up those uids manually and add them to the config,
> but that doesn't seem very nice.
> 
> Slightly crazy idea: we can generate uids by hashing the username. Uids
> are 32 bits nowadays, so the odds of a collision aren't that bad...
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1076#issuecomment-35409911
> .
