From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi-ffmpeg-codecs build fails
Date: Fri, 04 May 2018 20:08:08 +0000
Message-ID: <39590.c386719199@nixpkgs.nixlore.dev>
In-Reply-To: <39590@nixpkgs.nixlore.dev>
References: <39590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39590#issuecomment-386719199
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So unless I'm mistaken, shouldn't we just build chromium & provide a vivaldi output? The chromium build is huge & we don't want Hydra to have to do it multiple times. What's the intended use of ffmpeg-vivaldi-codecs?

I think we can disable libcxx building with ```use_custom_libcxx=false``` in args, though.
