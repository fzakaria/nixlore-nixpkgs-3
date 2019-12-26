From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Thu, 26 Dec 2019 20:13:31 +0000
Message-ID: <75888.c569126427@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-569126427
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Do you have the Nix option `auto-optimise-store` set (not sure it's relevant)?
> * Could you try without it (not sure it's relevant)?

Yes, I do! I just tested with it turned off and was unable to reproduce the issue after several test runs, where before I couldn't even get it to succeed once. So I'm pretty confident that is the source of the problem.

This means it won't be an issue on our build machines as I don't think we'll have that enabled there, but it will be an issue for any users trying to build docker images locally with `auto-optimise-store` turned on - like me. I'm hesitant to tell people to turn it off, or turn it off myself, because it does save me significant disk space savings.

This brings me back to my original approach of having tar and the script ignore these sorts of errors. We *know* that these files are in the nix store and are therefore immutable, other than having more hard links added. That means it should be safe to ignore such errors. In general I don't like ignoring errors, but in this case we can reasonably say there is only one way this error would present itself and we don't really care about that failure case. Is there another way we can make this work for users with this option enabled?
