From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: requireFile and nix-prefetch-url disagree on where a file should be in the nix store
Date: Thu, 03 Mar 2016 03:31:19 +0000
Message-ID: <13624.c191563678@nixpkgs.nixlore.dev>
In-Reply-To: <13624@nixpkgs.nixlore.dev>
References: <13624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13624#issuecomment-191563678
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, XCode finished downloading, but I run out of memory (despite XCode being 4 gigs, while I have 15.5 free). Maybe I'll cave and set up a swap file, but I'm not feeling that altruistic at the moment.

However, I managed to get XCode into the store by following the "large files" section here: https://nixos.org/wiki/How_to_add_files_to_the_nix-store

@dharaj, as a sanity check, could you run this and compare the hashes?

```
nix-hash --type sha256 --flat --base32 Xcode_7.2.dmg Xcode_7.2.dmg
```

You also might want to see if you have better luck by following the wiki page I mentioned above.
