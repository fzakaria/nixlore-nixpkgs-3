From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how should a persistent folder for a package be created?
Date: Wed, 11 Jan 2017 08:29:18 +0000
Message-ID: <21793.c271807806@nixpkgs.nixlore.dev>
In-Reply-To: <21793@nixpkgs.nixlore.dev>
References: <21793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21793#issuecomment-271807806
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess something in `/var/` sounds reasonable; the server Nix package
cannot create anything writeable on its own; wrapping the server so it
creates the directory on launch is an option, and the cleanest option is
creating a package from server and also creating a NixOS module for 
starting the server, which would create the directory.
