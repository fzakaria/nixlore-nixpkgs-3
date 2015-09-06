From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n: Add option to set console keymap from xkb
Date: Sun, 06 Sep 2015 17:52:06 +0000
Message-ID: <9675.c138104076@nixpkgs.nixlore.dev>
In-Reply-To: <9675@nixpkgs.nixlore.dev>
References: <9675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9675#issuecomment-138104076
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I put the stuff into apostrophes, so the number of possible meta-characters is lowered. In your version, perhaps the variables aren't processed when substituted into the command &ndash; I'm not sure &ndash; this always seemed magic to me (and it isn't very simple).

In shells, it's typically really difficult to be completely correct in this respect (and I personally really dislike that), so in many places we aren't. I think even spaces in filenames would cause problems on a few places, because on some places we didn't quote at all.
