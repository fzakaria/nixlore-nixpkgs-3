From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sun, 29 Mar 2015 05:54:25 +0000
Message-ID: <7047.c87361239@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87361239
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, all of these additional dependencies build fine on Darwin, but either the proper dylibs for Darwin aren't being built for them, or they somehow aren't properly linked to the `ffmpeg` and `ffplay` binaries.  They cause `ffmpeg` and `ffplay` to fail with `dyld: Library not loaded` errors.  If you could disable them for now, I will look into debugging them later along with some of the other dependencies.  

I'm a bit confused by what you are saying regarding `libmodplug`: it wasn't placed in the `!isDarwin` optionals section of `buildInputs` when you updated it here (see the above diff), which is where it needs to be in order to build correctly.
