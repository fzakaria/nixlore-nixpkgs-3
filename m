From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gramps package.
Date: Sun, 23 Nov 2014 16:46:41 +0000
Message-ID: <5090.c64124456@nixpkgs.nixlore.dev>
In-Reply-To: <5090@nixpkgs.nixlore.dev>
References: <5090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5090#issuecomment-64124456
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric Because it fails claiming it's an unknown flag.
@vbgl There's four messages. The first one shouldn't be there and I don't know how to fix it. The actual line in the code that causes this message to be displayed seems to be `if lin() and glocale.lang != 'C' and not gettext.find(GTK_GETTEXT_DOMAIN):` So basically `gettext.find('gtk30')` returns false. I hope someone more knowledgeable will recognize the issue behind this. The other three messages are "optional" plugins that I intend to add in the future but that aren't strictly necessary. The pyicu issue breaks sorting for strings with unicode but it seems to be limited to that. I'll try to fix this as well.
