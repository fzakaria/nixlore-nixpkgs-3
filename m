From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpm: support on darwin
Date: Tue, 12 May 2015 13:12:49 +0000
Message-ID: <7808.c101270327@nixpkgs.nixlore.dev>
In-Reply-To: <7808@nixpkgs.nixlore.dev>
References: <7808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7808#issuecomment-101270327
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure supporting gpm on mac is the correct fix for this (though its a problem in and of its self). Essentially, something is now requiring `vwm` which, through a chain of dependencies, eventually requires `gpm`.  I have been unable to figure out whats trying to call `vwm` be default though. As a temporary work around to those using mac you can comment out the line `vwm = callPackage ../applications/window-managers/vwm { };` and things will build.
