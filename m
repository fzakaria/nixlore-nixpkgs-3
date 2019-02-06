From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Wed, 06 Feb 2019 16:13:33 +0000
Message-ID: <54585.c461082610@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-461082610
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
plugin tlib cannot be found in nix_plugin_locations. Look for 'Dependency chain' in log to understand why it is required. This error is contained in function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[21]..vam#PluginDirFromName[1]..NixPluginLocation
```
and there's no `Dependency chain` in the logs.

I fixed it in my vim config by adding `tlib` as separate plugin https://github.com/kamilchm/.nixpkgs/commit/6eb7af9fbe097140b861922d0b156a384bd0fbe7
