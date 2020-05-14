From: "mitchellh" <mitchellh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Thu, 14 May 2020 00:33:35 +0000
Message-ID: <87639.c628317130@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#issuecomment-628317130
X-GitHub-Login: mitchellh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm largely of the opinion that the macvim package should just also export a `gvim` link, similar to llvm exporting a "false" gcc installation.
> 
> ```
>   postInstall = ''
>     ln -s $out/bin/mvim $out/bin/gvim
>   '';
> ```

It already does this, and this works no problem. Its just more idiomatic to use `mvim` with it. I think I mentioned this a few comments up. So, if the stance is we don't want to support `mvim`, that's fine its just a somewhat weird experience and have to rewire a decade or so of muscle memory. 😄
