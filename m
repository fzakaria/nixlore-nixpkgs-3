From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dzen2: add the dzen2 application
Date: Thu, 28 Nov 2013 11:08:26 +0000
Message-ID: <1169.c29456381@nixpkgs.nixlore.dev>
In-Reply-To: <1169@nixpkgs.nixlore.dev>
References: <1169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1169#issuecomment-29456381
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would: 

— use `sed -i` with multiple files to edit config.mk in both places and call it "configurePhase"

— run `make -C gadgets` in postBuild

— run ``make -C gadgets install` in postInstall

And set these actions inside the main expression. I think it would make the expression simpler…
