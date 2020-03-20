From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Fri, 20 Mar 2020 16:10:28 +0000
Message-ID: <69130.c601781586@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-601781586
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  More importantly: under a non-GUI to also handles the tty changes necessary to avoid flow control problems (which would occur if you used the plugin outside of the script).

Can you explain that part?

One disadvantage of the wrapping approach is that you won't be able to use nixpkgs to further customize that vim instance (for example installing additional addons). Couldn't something equivalent be achieved with

```
vimacs = pkgs.vim_configurable.customize {
  name = "vimacs";

  vimrcConfig = {
    customRC = ''
      startinsert
    '';
    packages.vimacs = with pkgs.vimPlugins; {
      start = [ vimacs ];
    };
  };
};
```

?
