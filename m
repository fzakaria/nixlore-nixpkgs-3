From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Fri, 20 Mar 2020 17:12:43 +0000
Message-ID: <69130.c601814255@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-601814255
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > More importantly: under a non-GUI to also handles the tty changes necessary to avoid flow control problems (which would occur if you used the plugin outside of the script).
> 
> Can you explain that part?
> 
> One disadvantage of the wrapping approach is that you won't be able to use nixpkgs to further customize that vim instance (for example installing additional addons). Couldn't something equivalent be achieved with
> 
> ```
> vimacs = pkgs.vim_configurable.customize {
>   name = "vimacs";
> 
>   vimrcConfig = {
>     customRC = ''
>       startinsert
>     '';
>     packages.vimacs = with pkgs.vimPlugins; {
>       start = [ vimacs ];
>     };
>   };
> };
> ```
> 
> ?

Emacs (and Vimacs, since it has the same key bindings) needs to pass through IXON, IXOFF when it is run, otherwise the terminal will capture C-s and C-q instead of pass it to vim.  That has to be turned off as emacs does.  One cannot do that in a vimrc file, as best as I know.

These are perhaps better questions for upstream.  The wrapper script is upstream and intentional here.
