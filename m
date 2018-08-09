From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] skypeforlinux: Add GSettings schemas
Date: Thu, 09 Aug 2018 10:23:43 +0000
Message-ID: <44652.c411711517@nixpkgs.nixlore.dev>
In-Reply-To: <44652@nixpkgs.nixlore.dev>
References: <44652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44652#issuecomment-411711517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wanted to do 2. for a long time but never got to i `wrap-gapps-hook`.

You can still run `wrapProgram $somefile "̈́''${gappsWrapperArgs[@]}"` in `postFixup` manually, the `gappsWrapperArgs` array will be populated by then.

Alternately, you can move the symlink creation to `installPhase`, which I think is the right thing to do anyway.
