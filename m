From: "willtim" <willtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixxx misses libmp4 for AAC or MP4 support
Date: Wed, 20 Sep 2017 22:37:14 +0000
Message-ID: <29472.c331000508@nixpkgs.nixlore.dev>
In-Reply-To: <29472@nixpkgs.nixlore.dev>
References: <29472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29472#issuecomment-331000508
X-GitHub-Login: willtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If building with "faad=1", then you need to provide faad2 and mp4v2 as buildInputs. The package override you provided above would not be sufficient.  What I did was to save the default.nix for mixxx and modify it to directly invoke mkDerivation with the modified sconsFlags and buildInputs, the package then built and ran successfully.  See the following blog post for an example of how to do this: http://sandervanderburg.blogspot.co.uk/2014/07/managing-private-nix-packages-outside.html

In the long term, the package needs to be modified to take an optional parameter to switch on/off this flag and corresponding dependencies. If I get time, I will assemble a pull request.
