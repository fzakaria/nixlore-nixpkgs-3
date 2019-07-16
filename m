From: "Matoking" <Matoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Tue, 16 Jul 2019 05:04:15 +0000
Message-ID: <64705.c511666114@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-511666114
X-GitHub-Login: Matoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Matoking Thanks for taking a look at this. I just built `protontricks` against your [appinfo_parse](https://github.com/Matoking/protontricks/tree/appinfo_parse) branch and was able to launch the program and select a game, but now I get a slightly different error:
> 
> ```
> ~> protontricks --gui
> protontricks (ERROR): Could not find Proton's App ID from appinfo.vdf
> protontricks (ERROR): Active Proton installation could not be found automatically.
> Proton installation could not be found!
> ```
> 
> Any ideas?

I pushed another update to the appinfo_parse branch at Matoking/protontricks@e58b09417c1452a720cc6eb216d2bdac4d371ea8. With some luck, it should work.

And if that doesn't work, another option is to upload the appinfo.vdf file somewhere and see what's wrong with it. It seems to contain information about all the games affiliated with the currently logged in Steam user, including the SteamPlay manifests which contain the "compat tool name to app ID" mapping Protontricks needs.
