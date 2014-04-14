From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix shell on containers, preserve session
Date: Mon, 14 Apr 2014 08:55:48 +0000
Message-ID: <2215.c40345289@nixpkgs.nixlore.dev>
In-Reply-To: <2215@nixpkgs.nixlore.dev>
References: <2215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2215#issuecomment-40345289
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok i think current workaround is disable dropping audit_control capability
in lxc. The problem nixos containers have is in even more constrained lxc
configurations like docker has.

I would also like to see nixos-container like command, but for non nixos
systems, using something like lxc. I have developed library that builds
portable, installable nixos containers based on lxc, but have no idea how
to integrate with nixpkgs.
On Apr 14, 2014 9:33 AM, "Eelco Dolstra" notifications@github.com wrote:

> Hm, login works fine in NixOS containers (i.e. NixOS running on NixOS in
> containers created with the nixos-container command), probably because the
> loginuid is not set when the container is created. Maybe lxc does set the
> loginuid before starting the container?
> 
> In any case disabling pam_loginuid is a bad thing because it disables
> auditing. Also, changing the login service is not enough, you'd have to get
> rid of all pam_loginuid uses (e.g. SSH logins won't work either).
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2215#issuecomment-40339751
> .
