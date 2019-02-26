From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Tue, 26 Feb 2019 07:35:43 +0000
Message-ID: <56338.c467329173@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-467329173
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is of interest to me since I am trying to make it easier to generate vim configurations (typically right now I generate a neovim wrapper for each nix-shell merging my global basic neovim configuration with project specific configurations https://github.com/NixOS/nixpkgs/pull/55635).
I am mostly familiar with vim-plug, but seems like many features of plugin managers are useless in our declarative context:
- deal with fetching sources (branch/source pinning): nix does it
- run some hook for compilation/ updating manifest: nix does it
- lazy loading : can lead to problems if handled by the plugin manager, it should be handled by plugins

so the native backend should be enough unless we want the vim config generator to be used outside of (running  `:PlugUpdate` and all).
