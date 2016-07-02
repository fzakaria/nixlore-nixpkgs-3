From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: include date in standard output
Date: Sat, 02 Jul 2016 16:00:36 +0000
Message-ID: <16663.c230108754@nixpkgs.nixlore.dev>
In-Reply-To: <16663@nixpkgs.nixlore.dev>
References: <16663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16663#issuecomment-230108754
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm My first idea was to [always add the date to the json](https://github.com/DavidEGrayson/nixpkgs/commit/895e3230ac3a63ca963b31b532722f386db03af7) but then I found [an example](https://github.com/NixOS/nixpkgs/blob/7475728593a49f09c4b7b959b15513aee38ab4b4/pkgs/build-support/upstream-updater/update-upstream-data.sh#L155-L159) of a tool in the nixpkgs repository that would be broken by that change because it uses `head` and `tail` to get specific lines of the output.

Still, if you think that it is best to unconditionally add the date to the JSON, then I would be happy to do that, because that's simpler and I think tools that parse the output should be written so they can handle that.
