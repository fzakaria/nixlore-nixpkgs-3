From: "trusktr" <trusktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_file_=E2=80=98nixpkgs/nixos=E2=80=99_was_not_found_i?= =?utf-8?q?n_the_Nix_search_path_(add_it_using_$NIX=5FPATH_or_-I)?=
Date: Mon, 06 Jan 2020 05:45:51 +0000
Message-ID: <28763.c571012594@nixpkgs.nixlore.dev>
In-Reply-To: <28763@nixpkgs.nixlore.dev>
References: <28763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28763#issuecomment-571012594
X-GitHub-Login: trusktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem when I ran a `nix-channel --remove nixos19` command followed by a `nix-channel --add <url> nixpkgs` command in order to rename a channel (I'm a total newb to NixOS trying to install for the first time right now and tinkering while at it). Then I was able to fix it by running `nix-channel --update`, which created the missing files at `/nix/var/nix/profiles/per-user/trusktr/channels/nixpkgs/nixos` which I believe were deleted when I ran the `nix-channel --remove` command.
