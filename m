From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: Matlab
Date: Sun, 17 Nov 2024 23:17:40 +0000
Message-ID: <56887.c2481667487@nixpkgs.nixlore.dev>
In-Reply-To: <56887@nixpkgs.nixlore.dev>
References: <56887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56887#issuecomment-2481667487
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a draft PR (#356831) that installs the latest version of Matlab using mpm as suggested by @arunoruto. Please have a look! 

The licensing part needs some work. Currently I'm bodging the paths so the license files are installed in the home directory. This means that we don't have any errors when activating Matlab as the current user has the correct permissions but this precludes multiple users using the same license. I might add an option to use another directory for licenses.
