From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Doxygen Docs for Nixpkgs Internals
Date: Sat, 10 Feb 2018 02:47:51 +0000
Message-ID: <34558.c364620388@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558#issuecomment-364620388
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I'll look into it! Doxygen was just for proof of concept since I was already familiar with it.
I agree – Javadoc is obscenely verbose (but works well when using non D-gen supported languages for the same reason). 

Oh yeah not sure if you noticed but in many cases I had to wrap lib code with `/** @cond EXCLUDE */` as Doxygen would get confused by the syntax, which adds a source of potential document breakage if changes are made to lib functions. The whole thing is messy.
