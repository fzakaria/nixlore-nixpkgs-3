From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werkzeug: patch reloader to find nix wrapped python scripts
Date: Wed, 27 Dec 2017 09:12:13 +0000
Message-ID: <33094.c354081213@nixpkgs.nixlore.dev>
In-Reply-To: <33094@nixpkgs.nixlore.dev>
References: <33094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33094#issuecomment-354081213
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well; I'm not sure that Werkzeug is in the wrong here.

Other than reassigning the value in python, I'm not sure it is possible to get `sys.argv[0]` to refer to something other than a python file when running a python file.  From the docs:

> argv[0] is the script name (it is operating system dependent whether this is a full pathname or not).

https://docs.python.org/3/library/sys.html#sys.argv

I'm happy to change this patch to check the `#!` (tell me if that's what you would prefer 😄), but I'm not sure that this should be up-streamed.  Upstream is doing something perfectly sensible; we are doing something quite crazy.
