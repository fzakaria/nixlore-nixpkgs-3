From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Wed, 14 Oct 2020 01:02:45 +0000
Message-ID: <41189.c708091562@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-708091562
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply @msteen. Indeed attempted to use it (latest available version) with `vscode-with-extensions`. The extension indeed attempts to write various files (`modifiedInternalSettings.json` which I found a `VSLS_SETTINGS_FILE="$PWD/test.json"` dirty workaround) but I am now stuck with some `./dotnet_modules/vsls-agent.lock` issue which for some obscure reason cannot be fixed with the usual `touch ./dotnet_modules/vsls-agent.lock`.

This whole vscode packaging thing that mutates its own install directory is becoming quite annoying as time passes. Those extensions developers really should avoid doing such things (in my opinion).

Any one knows how to get more debug information, the default log really is insufficient. I would like to get the `debug` log from `out/prod/extension-prod.js` (e.g.: `debug('lockSync stale')`). 

Might give it another try later, but I assume that the extension code (`*js`) itself might require patching.
