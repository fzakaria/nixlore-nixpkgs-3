From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs python repl isn't very terminal-friendly
Date: Tue, 09 Aug 2016 05:02:27 +0000
Message-ID: <17607.c238454256@nixpkgs.nixlore.dev>
In-Reply-To: <17607@nixpkgs.nixlore.dev>
References: <17607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17607#issuecomment-238454256
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, perhaps my issue is just using the default `python`. Note that this also affects transitive dependencies, so if I do `nix-shell -p pythonPackages.boto3` the python I get in there will also be unfriendly.

It's also kind of awkward to have the distinction, because if I do `nix-shell -p pythonPackages.boto3 pythonFull` I end up with no readline, but `nix-shell -p pythonFull pythonPackages.boto3` gives me a version with readline.

I don't know why the default attribute is the weaker version, and I don't necessarily want to replace it by `pythonFull`, but I do want the overall default experience to be good for people coming from other systems. As it stands, it seems like making readline optional adds some confusion.
