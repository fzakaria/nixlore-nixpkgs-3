From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Sat, 24 May 2014 08:48:33 +0000
Message-ID: <2582.c44081631@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44081631
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have option zncModules where would you specify a list
of modules(we already have them in nix) and relevant modules would be
symlinked to required path, so i guess you could do this with buildEnv or
something similar. I'm still thinking about having a default bootstrap
config, where web interface would be enabled by default :)

On Sat, May 24, 2014 at 8:47 AM, Alex Berg notifications@github.com wrote:

> Alright, I added lots more config stuff. I tested this on a bare system,
> and it starts the ZNC process. Here's what I added to my configuration.nix
> file.
> 
> services.znc = {
>   enable = true;
>   user = "znc";
>   createUser = true;
>   extraFlags = "--debug";
> };
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44079527
> .
