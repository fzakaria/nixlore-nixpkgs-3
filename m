From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram & friends depend on linux kernel shebang feature
Date: Sat, 21 Nov 2015 22:06:25 +0000
Message-ID: <11133.c158685801@nixpkgs.nixlore.dev>
In-Reply-To: <11133@nixpkgs.nixlore.dev>
References: <11133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11133#issuecomment-158685801
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever we do, I agree with @vcunat that we ought to have a way to inspect the flags used for a given wrapper. I've had cases where I would extend an existing package with an additional fixupPhase, use `wrapProgram` to set an important env-var, only to clobber the existing `.<prog>-wrapped` file (because of `mv $prog $hidden`, where `$prog` is now the existing wrapper). Having a way to inspect the flags could allow us to make `wrapProgram` only regenerate `<prog>`, merging the two flags - which is, IMO, the correct behavior.
