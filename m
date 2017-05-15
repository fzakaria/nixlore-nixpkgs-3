From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spacy: added Explosion AI spaCy, thinc and related tools
Date: Mon, 15 May 2017 20:08:43 +0000
Message-ID: <25791.c301589805@nixpkgs.nixlore.dev>
In-Reply-To: <25791@nixpkgs.nixlore.dev>
References: <25791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25791#issuecomment-301589805
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, I have updated the recipe for ftfy, changing its version to 4.4.3, the testing issue was fixed (see https://github.com/LuminosoInsight/python-ftfy/issues/75)

I have also added pip as a dependency for spaCy, because its `download` function would not work without it, adding the request (https://github.com/explosion/spaCy/issues/1063) to fix the code to account for the read-only status of the package home directory.
