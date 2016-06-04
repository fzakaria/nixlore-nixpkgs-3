From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install virtualenvwrapper for Python 3.5
Date: Sat, 04 Jun 2016 17:23:29 +0000
Message-ID: <15973.c223767512@nixpkgs.nixlore.dev>
In-Reply-To: <15973@nixpkgs.nixlore.dev>
References: <15973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15973#issuecomment-223767512
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically dependencies are added for a reason. It is a bit strange though, that we have things depending on specifically Sphinx 1.2.x, and not 1.3.x which is the default Sphinx. I suggest you have a look at `python-packages.nix`, and start updating packages, beginning with `virtualenvwrapper`, so that eventually you can get rid of Sphinx 1.2.x and use 1.3.x instead. 

At this point I do have to ask you. Why are you interested in `virtualenvwrapper`? Is it because you simply have to work with `virtualenv`? Since now you're on Nix you have a far more powerful tool for creating such environments: `nix-shell`
