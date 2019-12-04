From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kicad: cleanup, fix and update
Date: Wed, 04 Dec 2019 10:17:24 +0000
Message-ID: <74259.c561572173@nixpkgs.nixlore.dev>
In-Reply-To: <74259@nixpkgs.nixlore.dev>
References: <74259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74259#issuecomment-561572173
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this PR address the issue with kicad not finding the new libraries after updating?

I.e., right now `kicad` stores the current library path in its configuration:
```
$ grep nix/store -r ~/.config/kicad/
/home/gebner/.config/kicad/kicad_common:KICAD_SYMBOL_DIR=/nix/store/9rjjsly6vf5qawihvgvpf1vcx8dg899k-kicad-5.1.2/share/kicad/library
/home/gebner/.config/kicad/kicad_common:KICAD_TEMPLATE_DIR=/nix/store/9rjjsly6vf5qawihvgvpf1vcx8dg899k-kicad-5.1.2/share/kicad/template
/home/gebner/.config/kicad/kicad_common:KISYS3DMOD=/nix/store/9rjjsly6vf5qawihvgvpf1vcx8dg899k-kicad-5.1.2/share/kicad/modules/packages3d/
/home/gebner/.config/kicad/kicad_common:KISYSMOD=/nix/store/9rjjsly6vf5qawihvgvpf1vcx8dg899k-kicad-5.1.2/share/kicad/modules
```

Even if you update kicad, it still looks for footprints, etc. in the old path.
