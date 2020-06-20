From: "deluan" <deluan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Sat, 20 Jun 2020 02:20:21 +0000
Message-ID: <88928.c646922065@nixpkgs.nixlore.dev>
In-Reply-To: <88928@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#issuecomment-646922065
X-GitHub-Login: deluan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Releasing the `node_modules` used to build Navidrome's UI would be straightforward, but I don't see the advantage of downloading a huge tarball (445M uncompressed) to build a JS bundle of only 6.5M (uncompressed). Why not just download the JS bundle instead? What is the advantage of building this bundle during install time

Adding to that, building the GoLang server would also require downloading all libraries (go modules) used by the project from the Internet. I fail to see how this is different from what npm does...

Sorry if these may sound naive and even dumb questions, as this is my first contact with NixOS, and I don't know anything about its philosophy and how things work around here :)

And this is probably not the best place to discuss these things... :P
