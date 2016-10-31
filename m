From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools introduced breaking changes?
Date: Mon, 31 Oct 2016 15:01:04 +0000
Message-ID: <20016.c257317580@nixpkgs.nixlore.dev>
In-Reply-To: <20016@nixpkgs.nixlore.dev>
References: <20016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20016#issuecomment-257317580
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan well, there's nothing in these build steps that are telling nix to fetch a particular image from a remote repository, or anything... in fact despite the name `dockerTools.buildImage` never invokes the `docker` command at all :) so if you want it to pull an image from `foobar.com` then you need to use `pullImage` -- although, this command is currently broken :(
