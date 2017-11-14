From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Tue, 14 Nov 2017 15:56:29 +0000
Message-ID: <31475.c344304067@nixpkgs.nixlore.dev>
In-Reply-To: <31475@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#issuecomment-344304067
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally have it working, with themes!

Config value services.staytus.stateDir allows the user to chose a state dir. This keeps the logs around, and also tracks database state.
There is also a run directory. The service empties the run directory, regenerates configs based on the config values, and sets up a symlink to the log directory in the state directory.
    
There are two systemd services that are started. staytusjobs runs the job worker, and staytus the puma web server. Nginx handles static file accesses and passes off to puma when necessary.

Setting a theme is a matter of setting 
services.staytus.themes = { themename = ./path/to/theme/named/themename.zip };
services.staytus.theme = "themename";
