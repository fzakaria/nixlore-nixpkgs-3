From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werkzeug: patch reloader to find nix wrapped python scripts
Date: Wed, 27 Dec 2017 09:15:21 +0000
Message-ID: <33094.c354081640@nixpkgs.nixlore.dev>
In-Reply-To: <33094@nixpkgs.nixlore.dev>
References: <33094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33094#issuecomment-354081640
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sys.argv[0]` is the script name, which is an executable (in our case the wrapper). When `subprocess.call` calls it, it will just run it. And, in situations where there is no wrapper, the executable script would have a shebang, and so it would eventually just call the shebang.

Sphinx had made the same mistake a while ago
https://github.com/sphinx-doc/sphinx/issues/3400
