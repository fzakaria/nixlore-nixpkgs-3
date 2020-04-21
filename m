From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs GUI doesn't respect XDG_DATA_DIRS
Date: Tue, 21 Apr 2020 12:20:19 +0000
Message-ID: <85672.c617144863@nixpkgs.nixlore.dev>
In-Reply-To: <85672@nixpkgs.nixlore.dev>
References: <85672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85672#issuecomment-617144863
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, figured it out. Spacemacs had written environment variables to `.spacemacs.env` and read them there. That file had some stupid values for the environment variables and overwrote.

Sorry for bothering you maintainers! Well, at least if someone else hits this same issue, they might find the answer here.
