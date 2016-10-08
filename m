From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spellchecking - Hyphenation - Thesaurus
Date: Sat, 08 Oct 2016 03:06:38 +0000
Message-ID: <14430.c252398865@nixpkgs.nixlore.dev>
In-Reply-To: <14430@nixpkgs.nixlore.dev>
References: <14430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14430#issuecomment-252398865
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a survey last night to see how this could be handled across multiple implementations and found the following facts:
- GNU Aspell uses ASPELL_CONF if you run read_in_settings

Dictionaries in GNU Aspell aren't compatible with Hunspell, but given dictionary finding is done in Aspell patching it shouldn't be an issue to get it to look for dictionaries in a certain place, or force it to always read ASPELL_CONF.
- Hunspell's executable uses DICPATH to find dictionaries

Speciically, DICPATH is a list of dictionaries separated by ':', and are searched before other paths for dictionaries.
- Hyphen and Mythes dictionaries tend to be prefixed.

For example, you'd have /usr/share/hunspell/en_US, /usr/share/hyphen/hyph_en_US and /usr/share/mythes/thes_en_US_v2. There's no reason they can't all exist in one directory, and LibreOffice dictionaries do just that.
- Ispell usees ISPELL_DICTDIR and ISPELL_CONF

This is for the executable Ispell, so this can just be patched. DICTDIR is a single directory, so it's not the same as DICPATH.
- Enchant uses DICPATH

From reading the source code though it seems to treat it as a directory, not a PATH.
- Conclusion?

I think the best approach here would be to get projects upstream to handle DICPATH given how trivial it is. I opened an issue in the Hunspell project to see if this is the right idea. So far I have LibreOffice patched to do this and it works good.
