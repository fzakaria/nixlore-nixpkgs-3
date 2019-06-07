From: "JorisE" <JorisE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Fri, 07 Jun 2019 08:55:21 +0000
Message-ID: <62769.c499810222@nixpkgs.nixlore.dev>
In-Reply-To: <62769@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#issuecomment-499810222
X-GitHub-Login: JorisE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested with nix-review, builds and runs fine though I can't really test the functionality as I don't have a clue what it is supposed to do.

It is used for inspecting and debugging network issues when using Session Initiation Protocol (SIP). Maybe this [screenshots](https://github.com/irontec/sngrep/wiki/Screenshots) make it a little clearer :)

> Is it correct that this should only be runnable through root

For the package I haven't found a better solution in nixpkgs. Sngrep needs the permission to capture network traffic. 

For NixOS I have found that for wireshark this is solved by [using linux capabilities](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/wireshark.nix). I would have to look into that, so I think that would be another PR.
