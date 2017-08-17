From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename dependency attributes
Date: Thu, 17 Aug 2017 14:55:37 +0000
Message-ID: <28327.c323097890@nixpkgs.nixlore.dev>
In-Reply-To: <28327@nixpkgs.nixlore.dev>
References: <28327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28327#issuecomment-323097890
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, using "build inputs" for "_host_ build inputs" (GNU style) and "native build inputs" for "_build_ build inputs" (tautology, yeah) is another commonly recognized scheme. Typical example are C/C++ libraries and code generators: libraries are almost always "build inputs" (or _host_ build inputs in GNU style) and code generators are native build inputs (_build_ build inputs).

So, to me, current state of `buildInputs` and `nativeBuildInputs` is _fine_ (as long as we talk about  interface for package developers). If there is some internal inconsistency, it better be fixed, true.
