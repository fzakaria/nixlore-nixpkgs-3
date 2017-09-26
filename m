From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 07:04:33 +0000
Message-ID: <9682.c332105980@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332105980
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I am writing a derivation, I am probably not explicitly choosing a channel to build it against. Since different channels will provide different versions, I just want whatever is both compatible with my derivation, and available in that channel. Hence, pattern matching.

Right, but then the build becomes dependent on the 'channel', not on `<nixpkgs>`? Or..? (Also I'm assuming you mean writing a nix expression, I don't think it's common to write derivations by hand?)

> Since we don't use version numbers in derivations, we now have several packages providing the same library with a different version, but instead of having the same name, they are renamed `package-name_1_2_9`.

I don't understand what's being renamed if the package's files are the same name? I think you mean the attributes? But if so, what's the problem with attributes being renamed though? Isn't that avoiding name conflicts by specifying the version number in the attribute, how else would you do it?
