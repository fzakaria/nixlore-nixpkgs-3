From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Sat, 01 Apr 2017 16:00:11 +0000
Message-ID: <23819.c290929109@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-290929109
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The diff of FC_DEBUG=1 fc-match 'unifont:size=12:antialias=false' outputs between configurations gives

Could you please pastebin the full before and after? The diff is missing important context.

> Also, generally, changes like - autohint: False(s) + autohint: True(w) False(w) look suspicious to me. Not the "False -> True" part, but the multiplication part. I use the super-vanilla one-line default config, why does the default config produce some overrides? (I assume those sequences are overrides.)

They are not overrides, more like a default and a fallback. When there are multiple entries in a field, Fontconfig takes the first one it can satisfy. In this case, that is perfectly fine if it occurs in the pattern debugging, but without the omitted context I can't tell if that's line is from a pattern or from a match.

> In the worst case, I can live with ugly glyphs in conky, but this feels like a regression to me.

It certainly is a regression. I didn't look hard at bitmap font rendering because, well, they're supposed to be bitmaps! I'm also a little confused why there's a `unifont.ttf` file...
