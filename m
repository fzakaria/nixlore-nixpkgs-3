From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of webkitgtk24
Date: Fri, 24 Feb 2017 02:20:55 +0000
Message-ID: <18312.c282184866@nixpkgs.nixlore.dev>
In-Reply-To: <18312@nixpkgs.nixlore.dev>
References: <18312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18312#issuecomment-282184866
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems unlikely, for all the mentioned packages to be fixed in time for the upcoming stable. I'd support marking webkitgtk24 as broken. I've been running a [patch](https://github.com/bendlas/nixpkgs/commit/b5573b8f0a98d1949ea7d7be031be73112787f72) to do so for 2 master rebuilds now. The `kde5` derivation continues to evaluate and for `gnome3` I've just had to [deactivate an optional package](https://github.com/bendlas/nixpkgs/commit/3b0d68de6643324dff3ba4797f008ebf72ecaa9f) `bijiben`, [see](https://wiki.gnome.org/Apps/Bijiben/Hacking#TO_BE)

- We can continue to allow wkgtk24 for packages after assessing the security risk:
  - [x] guitarix
    Uses its (optional) wkgtk dependecy for a [preset downloader](https://api.musical-artifacts.com/guitarix-presets/). As long as nobody hacks that page, it should be fine.
  - [ ] gnucash26, seems to use wkgtk for help browser and possibly online banking features (i.e. bank-controlled content)
    gnucash probably is too big to fail ;-)
  - [ ] bijiben, if we don't want to drop it from gnome3's optional pacakges @lethalman ?
    It seems to use wkgtk for rendering user generated content (notes)
  - ...
- We should __not__ continue to allow wkgtk24 for these packages, by default:
  - [x] eclipse
    It's an optional dependency anyway, and it enables an integrated web browser (!)
  - [x] emacs
    see previous message
  - [ ] clawsmail
  - [ ] miro
    Those seem likely to be exposed to uncontrolled content through email / rss
  - ...
