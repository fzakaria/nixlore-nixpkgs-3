From: "andrewufrank" <andrewufrank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwd doesn't set the password in the installer.
Date: Mon, 01 May 2017 05:50:58 +0000
Message-ID: <7489.c298290314@nixpkgs.nixlore.dev>
In-Reply-To: <7489@nixpkgs.nixlore.dev>
References: <7489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7489#issuecomment-298290314
X-GitHub-Login: andrewufrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was bitten yesterday when installing - typing two different passwords the first time. then rerun the installer (which is fast, but this is not necessarily what a novice user expects) and set the password correct this time - unfortunately, this did not set the password to the new value. (i did manually edit the shadow file to get into the system - not recommended). for most new users this is a final problem.

I would recommend that you set up all what a user has to put into the config file initially - including the password, possibly encrypted. or set a default password to be changed on first run) and then run the installer without any user interaction. the question at the end was surprising to me. 
better even: let the user define a admin user with sudo privileges and password in the configuration and disallow login as root.
