From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make using separate debugging info easier.
Date: Tue, 20 Sep 2016 20:18:18 +0000
Message-ID: <15539.c248421307@nixpkgs.nixlore.dev>
In-Reply-To: <15539@nixpkgs.nixlore.dev>
References: <15539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15539#issuecomment-248421307
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat IIUC that would require that you have the derivation spec on the machine that runs the command. Maybe I'm using Nix "unusually" but I build all of my packages on a CI server then upload to a binary cache, only storing the store path of the "useful" output(s). This means that the derivation is gone forever (save checking out the nixpkgs version and git version of my package and building it again).

The way I have it now will work as long as you have any way to build the debug output, whether that is the derivation, or access to any binary cache with the debug output.
