From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: xelatex doesn't see fonts
Date: Tue, 27 Aug 2019 01:58:07 +0000
Message-ID: <24485.c525102651@nixpkgs.nixlore.dev>
In-Reply-To: <24485@nixpkgs.nixlore.dev>
References: <24485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24485#issuecomment-525102651
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unode I suppose the internals of the texlive packages were not designed to be a part of the public API, so they are not very convenient to use.  The `.pkgs` suffix is probably there in case we need to add some other attributes with information about the packages. It's important to note that we do want to separate different parts of packages (doc, bin, run, source), so an additional code would be needed in any case if you want to address a specific component. Perhaps a better API would use attrsets instead of lists, but, otherwise, this doesn't seem to be an issue.

If you have some specific ideas about how to improve the situation, feel free to open a new issue.
