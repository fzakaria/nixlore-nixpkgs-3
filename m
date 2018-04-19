From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split up pkgs/development/libraries
Date: Thu, 19 Apr 2018 19:42:23 +0000
Message-ID: <39169.c382857364@nixpkgs.nixlore.dev>
In-Reply-To: <39169@nixpkgs.nixlore.dev>
References: <39169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39169#issuecomment-382857364
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>but I always thought the package hierarchy was somewhat annoying and would rather have it flat like pkgs/z/zlib, pkgs/g/git

I used to agree with this but I have actually changed my mind. If done right the "nested-tree" style can be  fairly useful. For instance it's done well with ```pkgs/shells``` and ```pkgs/applications/window-managers``` - you can clearly see the shells and window-managers that we have packaged. I think the key is to be very specific and try to get rid of the "catchall" directories like ```pkgs/applications/misc```, ```pkgs/development/libraries```, and ```pkgs/development/tools```. The Nix expression language makes the name pretty much arbitrary but having a descriptive directory can be very useful for maintenance. In addition, I think it will fit nicely if we ever end up splitting up ```all-packages.nix``` into multiple files. (default.nix for each subtree?)
