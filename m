From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixpkgs-manual] wrapProgram needs clarification about required build input
Date: Wed, 03 Jun 2020 09:04:36 +0000
Message-ID: <57792.c638065729@nixpkgs.nixlore.dev>
In-Reply-To: <57792@nixpkgs.nixlore.dev>
References: <57792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57792#issuecomment-638065729
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to take this on, but am struggling to find a good section of the nixpkgs docs to move the documentation on `makeWrapper` to:

Currently, section 3.6 is a subsection of *stdenv* and contains notes about makeWrapper and substitute functions. While the substitute functions are indeed part of stdenv, the wrapper functions are not and require the nativeBuildInput of `wrapProgram`.

So from my perspective there are 3 ways of fixing that:

1. Keep documentation of *substitute* in section 3.6 and move documentation of *wrapProgram* somewhere else – but to which section?  
  This is structurally correct, as *makeWrapper* isn't part of stdenv and doesn't belong in that section then.
1. Keep documentation for both in 3.6, just add the remark that wrapper functions require an additional build input.  
  This is structurally wrong, but maintains a semantic cohesion.
1. Make *makeWrapper* part of *stdenv* and keep documentation unchanged.
