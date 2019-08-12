From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bukubrow: 2.4.0 -> 5.0.0
Date: Mon, 12 Aug 2019 18:31:04 +0000
Message-ID: <65489.c520542169@nixpkgs.nixlore.dev>
In-Reply-To: <65489@nixpkgs.nixlore.dev>
References: <65489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65489#issuecomment-520542169
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like...

`nix run '((import <nixpkgs> {config.firefox.enableBukubrow = true;}).firefox)' -c firefox`

and installing the extension from [AMO](https://addons.mozilla.org/en-CA/firefox/addon/bukubrow/) should work

Note that doing this with upstream nixpkgs (and bukubrow 2.4.0) will result in the extension complaining about the host app being out of date.
