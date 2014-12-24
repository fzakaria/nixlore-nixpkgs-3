From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim segfaults when executing python command
Date: Wed, 24 Dec 2014 22:15:47 +0000
Message-ID: <5457.c68076503@nixpkgs.nixlore.dev>
In-Reply-To: <5457@nixpkgs.nixlore.dev>
References: <5457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5457#issuecomment-68076503
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
        ( pkgs.vim_configurable.merge {
          cfg = { pythonSupport =false; python3Support =true; dosbinarySupport = true; perlSupport = true; rubySupport = true; /* netbeansSupport = true; */};
        })
```

See https://nixos.org/wiki/Howto_keep_multiple_packages_up_to_date_at_once
vim-nox has nothing to do with python, it implements socket based vim client/server communication. So just avoid vimNox and you should be fine
