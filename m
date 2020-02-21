From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notational-fzf-vim: patch plugin to fix missing runtime dependency
Date: Fri, 21 Feb 2020 23:54:41 +0000
Message-ID: <80657.c589885437@nixpkgs.nixlore.dev>
In-Reply-To: <80657@nixpkgs.nixlore.dev>
References: <80657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80657#issuecomment-589885437
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `buildInputs` does not do that. It will only add `rg` to the `PATH` during *build time*, but not during *runtime*.

Unfortunately we don't currently have an easy way to do this at runtime. It could be done in combination with plugin management (simply adding an appropriate snippet to the generated vimrc), but we don't currently do that.

To make sure ripgrep can be found by the plugin, you will need to patch the plugin's source to contain an absolute path to ripgrep. You can do that `substituteInPlace` / `sed` / patch files. You can either directly modify the references to `rg` or add some code to prepend ripgrep to `PATH`.
