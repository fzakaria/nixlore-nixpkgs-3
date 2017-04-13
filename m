From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo VM is old
Date: Thu, 13 Apr 2017 08:11:43 +0000
Message-ID: <24616.c293822810@nixpkgs.nixlore.dev>
In-Reply-To: <24616@nixpkgs.nixlore.dev>
References: <24616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24616#issuecomment-293822810
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slow progress.

Pharo upstream are telling me that they don't have the time to make a new source release of the VM. I suspect that everybody else is running binaries produced by their Jenkins CI (probably on Ubuntu.) I also don't know which commit from their master branch would be appropriate to build a NixOS package from because there are no tags and none of the individual commits look like obvious candidates to me.

Have to think about a new approach, possibly to replicate whatever their Jenkins CI is doing both in terms of build steps and also deciding which commits from their master branch are shippable.

Have to also think about whether that is an adequate solution. The reason I want to use Pharo via nixpkgs in the first place is that I have had a lot of problems with using the binaries provided by upstream. I want the nixpkgs version to be stable and dependable and this may require taking a different approach to upstream if they are just shipping their nightly builds all the time.
