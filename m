From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Bump beta driver to 361.18
Date: Tue, 02 Feb 2016 13:46:18 +0000
Message-ID: <12719.c178580565@nixpkgs.nixlore.dev>
In-Reply-To: <12719@nixpkgs.nixlore.dev>
References: <12719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12719#issuecomment-178580565
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bet it has to do with the GLVND infrastructure they're referring to in the release notes. I checked to make sure that all included libraries are installed, although since GLVND is open-source we might actually want to build that separately... anyway, nothing obvious there.

They do seem to be bundling libglx.so, for the first time, so that might be causing problems. I'm not sure what version of libglx it'd be, or what to do about it. I'd probably need to look at how it gets installed on a more traditional Linux system; Ubuntu or so.

Anyway, it'd be good to have this working before the driver leaves beta, but I don't think I'm likely to succeed. I'll take another poke or two at it, but you shouldn't expect anything.
