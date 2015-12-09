From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Move packages from all-packages.nix to python-packages.nix
Date: Wed, 09 Dec 2015 19:26:26 +0000
Message-ID: <11567.c163364817@nixpkgs.nixlore.dev>
In-Reply-To: <11567@nixpkgs.nixlore.dev>
References: <11567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11567#issuecomment-163364817
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having smaller, more easier to handle files, is a fair argument. You can indeed notice that GitHub already gets slow loading such large files.

I like having it in a single file as it makes searching easier; searching over a lot of files generally gets a lot slower in my editor (kate) although I could probably just use `git grep` instead.

But how would you split expressions in files then? One file per expression? We would get a lot of files, and you would still need to add `callPackage` in `python-packages.nix` with the occasional arguments as well, making it again error prone. 

In my opinion both have ways have their advantages and disadvantages, but if you would consider the extreme cases (all in one, or all in their own files) I would prefer the former.

Or maybe something in between? A file per first letter, and then just concatenate the attribute sets?
For some letters (`p`) the files will still be large but it should at least be manageable.
