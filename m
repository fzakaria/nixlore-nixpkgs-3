From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run setup.py; getting "Permission denied" error
Date: Mon, 30 Mar 2015 19:09:16 +0000
Message-ID: <7088.c87794539@nixpkgs.nixlore.dev>
In-Reply-To: <7088@nixpkgs.nixlore.dev>
References: <7088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7088#issuecomment-87794539
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to fix your specific problem, but I believe that if you omit the `src` attribute, you'll get what you want (i.e., a shell environment suitable for working with the package). Add more stuff to the environment via `buildInputs`.  Also, supplying a `version` is redundant in this case. That's how I use `nix-shell`, anyway.
