From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhc: remove
Date: Mon, 08 Apr 2019 16:23:56 +0000
Message-ID: <59143.c480902341@nixpkgs.nixlore.dev>
In-Reply-To: <59143@nixpkgs.nixlore.dev>
References: <59143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59143#issuecomment-480902341
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `NIXPKGS_ALLOW_BROKEN=1` it still builds for me (I get a lot of deprecations warnings with Ruby 2.5 though), so I suggest that we keep the attribute in `all-packages.nix` for now:
> 
> ```nix
> {
>   # ...
>   rhc = throw ''
>     `rhc` has been removed as it's marked as broken since 2018-02 and 
>     officially abandoned by upstream.
>   '';
> }
> ```

Yeah, having a message would be helpful. Though I think that should be in `aliases.nix`.
