From: "snrubthinks" <snrubthinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Sun, 01 Mar 2026 06:57:48 +0000
Message-ID: <57780.c3979322918@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-3979322918
X-GitHub-Login: snrubthinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, affecting `bemenu` and `wmenu` with the following error message:

```
(process:1254844): Pango-WARNING **: 17:50:36.883: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Mono 9.999'

(process:1254844): Pango-WARNING **: 17:50:36.884: font_face status is: file not found

(process:1254844): Pango-WARNING **: 17:50:36.884: scaled_font status is: file not found

(process:1254844): Pango-WARNING **: 17:50:36.889: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Mono 9.999'

(process:1254844): Pango-WARNING **: 17:50:36.889: font_face status is: file not found

(process:1254844): Pango-WARNING **: 17:50:36.889: scaled_font status is: file not found
```

`fc-cache -fr` worked in my case.
