From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Sat, 02 Feb 2019 15:50:39 +0000
Message-ID: <54585.c459975508@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-459975508
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the features of vim-addon-nix should be split into individual repositories (syntax vs gf vs syntax checker) and it should be made optional
@nagisa:  All I asked for replacing this function in nixpkgs and testing it:
````
  fun! NixPluginLocation(name)
    let path = get(g:nix_plugin_locations, a:name, "")
    if $out != "" && path == ""
      echoe "plugin ".a:name." cannot be found in nix_plugin_locations. Look for 'Dependency chain' in log to understand why it is required. This error is contained in ".expand('<sfile>')
      cq!
    endif
    let path == "" ? vam#DefaultPluginDirFromName(a:name) : path
    return path
  endfun

```
