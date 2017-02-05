From: "jansuchomel" <jansuchomel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode packages are no longer downloadable
Date: Sun, 05 Feb 2017 17:59:19 +0000
Message-ID: <22465.c277536518@nixpkgs.nixlore.dev>
In-Reply-To: <22465@nixpkgs.nixlore.dev>
References: <22465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22465#issuecomment-277536518
X-GitHub-Login: jansuchomel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get the current url as a redirect from these urls:

- https://vscode-update.azurewebsites.net/latest/linux-x64/stable
- https://vscode-update.azurewebsites.net/latest/linux-ia32/stable
- https://vscode-update.azurewebsites.net/latest/darwin/stable .

To get the redirect url, run for example:
`curl -w "%{url_effective}\n" -I -L -s -S https://vscode-update.azurewebsites.net/latest/linux-x64/stable -o /dev/null`.
