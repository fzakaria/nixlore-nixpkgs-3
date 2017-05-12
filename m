From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt5.qtbase` build failure on darwin
Date: Fri, 12 May 2017 14:47:49 +0000
Message-ID: <25723.c301097284@nixpkgs.nixlore.dev>
In-Reply-To: <25723@nixpkgs.nixlore.dev>
References: <25723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25723#issuecomment-301097284
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured I'd open the issue as, unless I'm misremembering, something changed to break this build, so maybe there's a common fix we can apply here without investing too much time in the autopsy, or, better, maybe there's something we should do to the stdenv to prevent this. When @copumpkin ran into this in the linked issue he was working on `rtags`, but I don't see anything in his commit on that derivation that obviously addresses this problem. This makes me think that there's something in the update to llvm-4 that jostled this build, but I haven't had time to look into it yet.
