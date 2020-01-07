From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Tue, 07 Jan 2020 03:15:41 +0000
Message-ID: <48462.c571414695@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-571414695
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a WIP: that allows one to hint at how many layers to put where: https://github.com/tomberek/nixpkgs/blob/tom/docker_hints/pkgs/build-support/docker/default.nix#L299

Usage would be something like:
```
let
repeat = n : a : accum : if n == 0 then accum else repeat (n - 1) a (accum ++ [a]);
r = n : a : repeat n a [];  
in
buildLayeredImage {
hints = (r 5 10 ) ++ ( r  100 1)
...
}
```
... meaning to create 5 layers of 10 paths each, then up to the next 100 layers having 1 path each. The order is the same as how the current system works. This just groups them differently.
