From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: cannot open shared object file: Operation not permitted
Date: Mon, 23 Sep 2019 17:24:53 +0000
Message-ID: <69281.c534199854@nixpkgs.nixlore.dev>
In-Reply-To: <69281@nixpkgs.nixlore.dev>
References: <69281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69281#issuecomment-534199854
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this is a bug in webengine. If I turn off the chrome sandbox it loads the plugin just fine from any location. When sandbox is on, it only loads the plugin if its in one of the hardcoded locations it looks for it when no specified on command line. Which means that webengine must not load the widevinecdm plugin into the sandbox unless it exists in one of the predefined locations. I'll file a bug upsteam.
