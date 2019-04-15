From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableGhostscriptFonts enabled, but no ghostscript fonts are showing up
Date: Mon, 15 Apr 2019 14:36:35 +0000
Message-ID: <59379.c483278333@nixpkgs.nixlore.dev>
In-Reply-To: <59379@nixpkgs.nixlore.dev>
References: <59379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59379#issuecomment-483278333
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also important -- I tried copying the ghostscript fonts into my home directory. `fc-cache` sees them but `fc-list` ignores them there as well:

```
/home/jeremy/.local/share/fonts: caching, new cache contents: 52 fonts, 0 dirs
```

This is either a bug in `fontconfig` or (more likely?) some option in `fonts.conf` is telling fontconfig to ignore the fonts.
