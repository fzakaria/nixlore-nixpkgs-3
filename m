From: "Aneeqasif" <Aneeqasif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Mon, 07 Jul 2025 10:01:47 +0000
Message-ID: <85336.c3044272700@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-3044272700
X-GitHub-Login: Aneeqasif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use Python. Something like this:
> 
> `bcrypt-wrapper.py`:
> ```python
> # /// script
> # requires-python = ">=3.8"
> # dependencies = [
> #   "bcrypt >= 4.3.0",
> # ]
> # ///
> 
> import sys
> import bcrypt
> 
> input = sys.argv[0].encode("utf-8")
> hashed = bcrypt.hashpw(input, bcrypt.gensalt())
> print(hashed.decode())
> ```
> 
> Then `uv run brcrypt-wrapper.py "test123"`.

one thing that i wanna ask is does this script produce same hash for same input string?
if not then how syncthing is gonna cross check that the password that the user entered in the browser is same as what the hash in gui.password is generated from?
