From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: new packages ConnMan v1.20 and connman-ui
Date: Sun, 05 Jan 2014 09:23:05 +0000
Message-ID: <1456.c31599877@nixpkgs.nixlore.dev>
In-Reply-To: <1456@nixpkgs.nixlore.dev>
References: <1456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1456#issuecomment-31599877
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we are talking about the same things. With mkOverride you
can override options that have already been set in other enabled modules in
your configuration.nix file by specifing priority and value you want to
set. For example:

networking.useDHCP = mkOverride 50 true;

This is really usefull and i'm not sure if assertions break this?
On Jan 5, 2014 1:16 AM, "Matej Cotman" notifications@github.com wrote:

> Never used mkOverride before .. but I did some research.. if I understand
> everything ... something like this:
> 
> ```
> networking = {
>   useDHCP = mkDefault false;
>   wireless.enable = mkDefault true;
>   networkmanager.enable = mkDefault false;
> };
> ```
> 
> if not... tell me more :)
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1456#issuecomment-31592692
> .
