From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups tries to use executables from /opt/OpenPrinting-Lexmark
Date: Tue, 05 Feb 2019 08:33:23 +0000
Message-ID: <55185.c460553235@nixpkgs.nixlore.dev>
In-Reply-To: <55185@nixpkgs.nixlore.dev>
References: <55185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55185#issuecomment-460553235
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as if the PPD files need patching since `ag /opt` in `/etc/cups` yields
```
ppd/MyPrinter.ppd
198:*cupsFilter: "image/tiff 0 /opt/OpenPrinting-Lexmark/cups/lib/filter/-"
199:*cupsFilter: "image/jpeg 0 /opt/OpenPrinting-Lexmark/cups/lib/filter/-"
200:*cupsFilter: "image/gif 0 /opt/OpenPrinting-Lexmark/cups/lib/filter/-"
…
```
I tried a number of things that did not work, among them adding stuff like
```
sed -ri 's|/opt/OpenPrinting-Lexmark/cups/lib/filter|${cups-filters}/lib/cups/filter|' opt/OpenPrinting-Lexmark/ppds/Lexmark/*.ppd
```
to the `installPhase` of `postscript-lexmark`. Since my knowledge about PPDs and the overall CUPS setup is very limited any help would be appreciated.
