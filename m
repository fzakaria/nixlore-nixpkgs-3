From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack seems to have incorrect runtime dependencies
Date: Wed, 04 May 2016 17:43:01 +0000
Message-ID: <15216.c216944363@nixpkgs.nixlore.dev>
In-Reply-To: <15216@nixpkgs.nixlore.dev>
References: <15216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15216#issuecomment-216944363
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, yes, they should keep their external command resolution stuff in a single place 😞 

An alternative approach that could also work is for you to wrap the stack executable (this is more painful for a library) with a wrapper script that sets the `PATH` variable to whatever we consider suitable. We have some automation around `makeWrapper` today that facilitates things like that, but my first inclination would be to patch it.
