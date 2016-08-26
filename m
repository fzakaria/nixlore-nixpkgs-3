From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.linux.override { extraConfig = ... } stopped working?
Date: Fri, 26 Aug 2016 17:15:35 +0000
Message-ID: <17989.c242795239@nixpkgs.nixlore.dev>
In-Reply-To: <17989@nixpkgs.nixlore.dev>
References: <17989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17989#issuecomment-242795239
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant is that I've had to do something like `boot.kernelPackages = let self = linuxPackagesFor myKernel self; in self`, otherwise the override fails to propagate.
