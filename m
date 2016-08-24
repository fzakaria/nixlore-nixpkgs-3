From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse with Marketplace does not work (glib gschemas error)
Date: Wed, 24 Aug 2016 18:52:20 +0000
Message-ID: <16521.c242170754@nixpkgs.nixlore.dev>
In-Reply-To: <16521@nixpkgs.nixlore.dev>
References: <16521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16521#issuecomment-242170754
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been unable to reproduce this but I agree with @vcunat that it might very well be solved by tweaking the `XDG_DATA_DIRS` environment variable. To test this hypothesis you can add `--prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"` to the `makeWrapper` call in [build-eclipse.nix](https://github.com/NixOS/nixpkgs/blob/672447f1ada85a38f1b1f7d909d72977658abcb4/pkgs/applications/editors/eclipse/build-eclipse.nix#L37-L40).
