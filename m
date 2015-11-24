From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipelight: Add support for 32 bit linux via #9000
Date: Tue, 24 Nov 2015 05:25:59 +0000
Message-ID: <11060.c159152954@nixpkgs.nixlore.dev>
In-Reply-To: <11060@nixpkgs.nixlore.dev>
References: <11060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11060#issuecomment-159152954
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it on my 64 bits machine. Still work well here.

Maybe you need to start anew?:

In order to start anew (remove all pipelight plugins and pipelight data):
-  Open the _profile directory_ by clicking on the _Open Directory_
  button.
-  Close the browser.
-  Manually delete the `pluginreg.dat` file you will find there.
-  `rm ~/.mozilla/plugins/libpipelight-*`
-  `rm -r ~/.cache/pipelight`
-  `rm -r ~/.wine-pipelight`

After these steps, my previous version of the silverlight plugin was no longer detected.

Afterward I perform the steps I previously listed.

I however noticed that the `~/.wine-pipelight` gets created on first firefox lauch and that the
silverlight plugin is not detected at this point. In order to make it work, I closed firefox
a second time, deleted the `pluginreg.dat` again (not sure if required) and lauched firefox and now I see the plugin which I use to watch netflix movies.
