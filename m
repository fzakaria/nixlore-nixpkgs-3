From: "yokto" <yokto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spellchecking - Hyphenation - Thesaurus
Date: Sun, 03 Apr 2016 21:16:05 +0000
Message-ID: <14430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14430
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Spelling - Hyphenation - Thesaurus

Make spellchecking work properly in all languages. I think the focus should be on hunspell.
FF, Libreoffice, KDE (sonnet) all use hunspell.
### Relevant Components
#### spellchecking
- Hunspell (supersedes MySpell, probably most common, lots of languages)
- Aspell (supersedes ISpell, probably second most common, lots of languages)
- HSpell (spell checking for Hebrew)
- voikko (spell checking for Finnish)
- Enchant (meta: can use Hunspell/Aspell/HSpell)
- Sonnet (KDE: can use Hunspell, voikko, HSpell)
- Firefox (uses Hunspell)
- LibreOffice (uses Hunspell)
- ... various others
#### Hyphenation - Thesaurus (TODO)
### Current state
#### Spellchecking
- _hunspell_: has some languages but not all available / files are found by some programs and not by others
- _aspell_: (TODO)
### Sources for hunspell

_hunspell_: Libreoffice has a nice collection https://github.com/LibreOffice/dictionaries. This also contains Thesaurus and Hyphenation

...
### Paths

_Aspell_: probably works with the variable $ASPELL_CONF

_Hunspell_: is more problematic because the callee decides on where it searches for the files.

Hunspell files go in (as is the case currently):
/run/current-system/sw/share/myspell/dict && /run/current-system/sw/share/hunspell/
~/.nix-profile/share/myspell/dict && ~/.nix-profile/share/hunspell

enchant and firefox (maybe throught enchant) are smart enough to find them there because of $XDG_DATA_DIRS

sonnet (KDEs spellchecker) and LibreOffice are not smart enough.

...
### Packages
#### Spellchecking

hunspell-dict-en-us (exist in NixOS)
aspell-dict-en (exist in NixOS)
#### Thesaurus

mythes-en (name in Debian)
#### Hyphenation

hyphen-en (name in Debian)
#### Meta packages

Should there be meta packages for languages? Or for all languages?
#### Tasks
- [ ] make hunspell, hyphen and mythes packages from LibreOffice/dictionaries
- [ ] ensure files are found for hyphen and mythes
- [x] fix sonnet: complain upsteam about them not obeying XDG Standard?
- [ ] fix libreoffice: (TODO)
- [ ] package: voikko

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14430
