From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] No require file
Date: Mon, 07 Apr 2014 15:49:34 +0000
Message-ID: <2160.c39747340@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160#issuecomment-39747340
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok i guess hiding unfree packages kinda makes sense. The problem is that
you have unfree packages that can be auto installed(like ati_unfree).
On Apr 7, 2014 5:32 PM, "Eelco Dolstra" notifications@github.com wrote:

> No, it mostly is about requireFile. The use of requireFile makes it
> impossible to install a package (and by extension, a NixOS module that
> depends on it) automatically. Since the point of a package manager is to
> automate installation, that's a big problem. Essentially, if a package
> shows up in "nix-env -qa", users should be able to expect that "nix-env -i"
> installs it without further intervention.
> 
> However, if we hide unfree packages by default (#2134https://github.com/NixOS/nixpkgs/issues/2134),
> this becomes less of an issue, since then the user explicit has to ask for
> it.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2160#issuecomment-39745206
> .
