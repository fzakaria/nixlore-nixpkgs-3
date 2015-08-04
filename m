From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 16:53:07 +0000
Message-ID: <9110.c127673635@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127673635
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that if we use a strong one, the first font in the defaultFonts list will be used even if it doesn't support the requested language. That doesn't seem a good default behavior to me.

Yes, that is correct. That would be inappropriate behavior for the default settings.

While the configuration files are parsed in order, that does not mean that later ones have lower priority. On the contrary, consider this, from the manual:

`<alias>`
Alias elements provide a shorthand notation for the set of common match operations needed to
substitute one font family for another. They contain a `<family>` element followed by optional
`<prefer>`, `<accept>` and `<default>` elements. Fonts matching the `<family>` element are edited to
prepend the list of `<prefer>`ed families before the matching `<family>`, append the `<accept>`able
families after the matching `<family>` and append the `<default>` families to the end of the family list.

We may need to move that config file. According to the `README` the standard ranges are:
```
 00 through 09          Font directories
 10 through 19          system rendering defaults (AA, etc)
 20 through 29          font rendering options
 30 through 39          family substitution
 40 through 49          generic identification, map family->generic
 50 through 59          alternate config file loading
 60 through 69          generic aliases, map generic->family
 70 through 79          select font (adjust which fonts are available)
 80 through 89          match target="scan" (modify scanned patterns)
 90 through 99          font synthesis
```
Therefore, it may be more appropriate to do these settings in `60-nixos-generic-aliases.conf`. Moving the settings to a higher precedence would very likely solve this problem.
