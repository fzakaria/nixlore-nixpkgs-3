From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor to generic
Date: Sat, 28 Feb 2015 11:50:09 +0000
Message-ID: <6602.c76522938@nixpkgs.nixlore.dev>
In-Reply-To: <6602@nixpkgs.nixlore.dev>
References: <6602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6602#issuecomment-76522938
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat
I migrated the build away from using variables specified true/false it now relies on whether the build input is null or not (except in the case where features/build inputs are disabled by default).  The only thing that would make sense is adding optionals for build inputs that are disabled by default and for specifying versions that build inputs apply to so that you aren't downloading additional dependencies older version.

I also changed it so that even though the build inputs are passed by default if you override them to null it will disable the features that depend on the build input (it passes the inverse flag e.g. --disable-<feature>, otherwise if the build input is detected is passes --enable-<feature>).

@offlinehacker
I wasn't sure what needs to be done since I haven't dealt with cross compilation in relation to nix.  I have already setup native build inputs so it should be ok there.  I am not sure how ever if the way I have os/platform specific portions will work or not (currently only multithreading has anything explicitly platform specific).  The other part I wasn't sure of is determining the OS that you are cross compiling for, since it needs to be specified for FFmpeg, in the past the target OS was just explicitly set to linux, I added a section to return the target OS, but I don't know that it will work or not.

@vcunat @viric
I planned on only adding the necessary versions, but wanted input incase anyone felt differently and as a proof of concept that all branches work.
