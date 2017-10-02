From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Wrapper causes symlinks to be created all over the place
Date: Mon, 02 Oct 2017 05:49:33 +0000
Message-ID: <27866.c333446098@nixpkgs.nixlore.dev>
In-Reply-To: <27866@nixpkgs.nixlore.dev>
References: <27866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27866#issuecomment-333446098
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a problem where /var/lib/gogs/public had a symlink to an older installation of gogs. Creating symlinks isn't ideal and it's good to hear STATIC_ROOT_PATH is introduced.

I'm guessing removing most of the --run lines in the wrapper and adding STATIC_ROOT_PATH to the gogs module is the way to go?
