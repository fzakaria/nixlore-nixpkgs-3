From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: 'CoreFoundation/CFAttributedString.h' file not found
Date: Tue, 10 Jan 2017 02:22:22 +0000
Message-ID: <13778.c271468308@nixpkgs.nixlore.dev>
In-Reply-To: <13778@nixpkgs.nixlore.dev>
References: <13778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13778#issuecomment-271468308
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so putting cf-private first in the list of inputs does seem to fix the problem. What you have to make sure though is that CoreText is inserted before all other frameworks (that depend on CF).

see: f85fc4bbbff22db848ecc1cf0834c20d6c57cf57
