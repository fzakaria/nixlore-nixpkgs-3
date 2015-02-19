From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go build seems to operate entirely in its $out directory, preventing debugging
Date: Thu, 19 Feb 2015 21:06:39 +0000
Message-ID: <6462.c75135970@nixpkgs.nixlore.dev>
In-Reply-To: <6462@nixpkgs.nixlore.dev>
References: <6462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6462#issuecomment-75135970
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run `nix-build -K -A go`, then the build fails (that's an issue with my setup, and not what I'm reporting here). 

When the build fails, it says 

```
note: keeping build directory '/path/to/your/tmp'
```

so I `cd` into there. I usually find extracted build files in there and `env-vars`, and can poke around the broken build to find out what's wrong.

The go build, on the other hand, only has `env-vars` in there, because it does all its work in the `$out` directory. 

Does that make more sense?
