From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell mkDerivation env attribute sucks in the source
Date: Tue, 27 Nov 2018 20:54:36 +0000
Message-ID: <51079.c442213314@nixpkgs.nixlore.dev>
In-Reply-To: <51079@nixpkgs.nixlore.dev>
References: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079#issuecomment-442213314
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay.  I followed your example through.  The `shell.nix` file generated as you did above doesn't reference `./.` and building it doesn't suck any of it in as you would expect.  I understand your point to be that the current directory was only sucked in because it was referenced in my `.nix` file.

I don't disagree with this.  What I am saying is when you used to use the `.env` attribute, it seemed to totally ignore the `src` variable.  Now it seems to suck it in despite (at least to my understanding) not needing to.  You can see this above in my example where I set `src` to throw an exception.  Under 18.03 no exceptions are raised.  Under 18.09 it explodes in your face.

Strangely, in my testing, whether it explodes or not seems to depend on exactly what libraries you include.  If you include just `base` it is okay.  If you include `bytestring` it is okay.  If you include `unamb` or `linear` it explodes in your face.  Seems a bit strange.

Thanks!  -Tyson
