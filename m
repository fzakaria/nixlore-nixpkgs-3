From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Sat, 24 May 2014 17:31:21 +0000
Message-ID: <2582.c44093872@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44093872
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look into /pkgs/applications/networking/znc/modules.nix we do
exactly that, install modules to ${prefix}/lib/znc :) So i like the idea of
mutable flag and config being overwritten on every start. So if you want we
can split work and i implement modules option and you implement mutable
config.

On Sat, May 24, 2014 at 4:14 PM, Alex Berg notifications@github.com wrote:

> Update: I found docs which tell us how ZNC finds modules.
> 
> Modules can be added or removed easily. Modules can be stored in
> ~/.znc/modules and /usr/local/lib/znc by default. ZNC installs its modules
> to that second directory, which in fact is ${prefix}/lib/znc, but this can
> be changed with ./configure --module-prefix=DIR before compiling.
> 
> ZNC will first look in the local sub-directory modules when searching for
> modules. Only files that end with ".so" will be seen as a module. To remove
> modules you can simply delete them from the folder. No other configuration
> changes or restarts are necessary. To remove, but also keep a module for
> later use you can also change the name, like: mv sample.so sample.so_.
> - http://wiki.znc.in/Modules#Managing_Modules
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44088469
> .
