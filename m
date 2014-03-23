From: "karltk" <karltk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenJDK pollution
Date: Sun, 23 Mar 2014 23:23:52 +0000
Message-ID: <951.c38401544@nixpkgs.nixlore.dev>
In-Reply-To: <951@nixpkgs.nixlore.dev>
References: <951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/951#issuecomment-38401544
X-GitHub-Login: karltk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The duplicates in `$out/jre/bin` and `$out/bin` are by design and should be kept. This is how the JDK has historically been installed, and you'd probably break a lot of scripts and development systems if you deviated from that too much. 

The `src.zip` should definitely be kept. That's where most IDEs go to get the source code for the standard library when you use the integrated debuggers of the IDE.

The `demo` and `sample` are at best nice to have. Debian/Ubuntu provide these in a separate `-demo` package.

Not sure about the rest of the files. `LICENSE` should probably be kept somewhere, for legal reasons.
