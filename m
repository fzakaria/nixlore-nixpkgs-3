From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Tue, 08 Dec 2015 15:59:48 +0000
Message-ID: <9415.c162927138@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-162927138
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into a similar issue trying to get nix's blender running on Fedora: blender wouldn't find `i965_dri.so`. Here are the steps that I had to do to make this work - notably I also had to set LIBGL_DRIVERS_PATH in addition to LD_LIBRARY_PATH (hence why I'm posting this here - this hasn't been mentioned above yet):
1. Create a folder for any additionally required OpenGL drivers/libraries.
2. Run
   
   ```
   LIBGL_DEBUG=verbose LD_LIBRARY_PATH=/path/to/drivers LIBGL_DRIVERS_PATH=/path/to/drivers blender
   ```
   
   If this works, great! You can drop `LIBGL_DEBUG=verbose` in future invokations.
3. If it doesn't work due to a missing file, create a symlink to the missing file from your driver folder and go back to step 2.

`LD_DEBUG=libs` may help too in step 2 in case you don't get enough output from `LIBGL_DEBUG=verbose` - but I didn't have to use it.
