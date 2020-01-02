From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 02 Jan 2020 17:22:43 +0000
Message-ID: <76653.c570277189@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-570277189
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only way I can see of doing incremental builds is by generating a nix expression for each file, as in https://github.com/nmattia/snack, though I am not sure this sort of thing lives in nixpkgs and as you have said, if you need to rebuild a library a lot it may make more sense for it to be in your home directory.

I will try to add the building each file separately and seeing how it goes, the ways I can see of doing this are:
- grepping the Everything file for import statements
- running find in the directory for *.agda

I'm not sure which of these is preferable

I have actually never really tried to compile anything before, I'll give it a try.

One final thing, I believe that agda does not accept having multiple library files, would it be worth adding an option in `agdaWithPackages` to add extra lines to the generated library file (which could point to home directory libraries), I think it would be useful but doesn't seem very nixy
