From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: fix #49089 by adding libraries files
Date: Thu, 14 Mar 2019 17:48:11 +0000
Message-ID: <57452.c472985644@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452#issuecomment-472985644
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't fully agree for removing version without 3D. I agree that the version without libraries is now useless because the user can override the libraries paths, while it was not possible (I think) in my first draft because of the wrapper. Furthermore, they are mandatory for any basic usage, except for advanced users who could use custom/development libraries.
On the contrary, the 3D packages can be seen, IMHO, as a add-on that is not necessary. I don't feel comfortable adding 5GiB to the closure size for an add-on… For instance, the Archlinux packages split the libraries in two parts: 3d packages and the others.
