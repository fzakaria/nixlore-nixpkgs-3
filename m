From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 28 Jul 2018 18:06:26 +0000
Message-ID: <43795.c408625330@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-408625330
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The startup time issue is due to quadratic R(UN)PATH lookup. If we could stop relying on R(UN)PATHs and use absolute paths it would go away. @sphalerite was working on this; Darwin already does it; we could rip a bunch of fragile junk out of ld-wrapper or we did.

For the record I'm for separate all-dynamic and all-static nixpkgs. I don't think Haskell should be a special case, but yes the status quo is untenable.
