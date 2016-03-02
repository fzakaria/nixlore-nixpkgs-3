From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Respect umask settings in Transmission config
Date: Wed, 02 Mar 2016 17:33:09 +0000
Message-ID: <13619.c191341154@nixpkgs.nixlore.dev>
In-Reply-To: <13619@nixpkgs.nixlore.dev>
References: <13619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13619#issuecomment-191341154
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurred to me: one way to retain the old behavior but still respect the user would be to switch the original statement around, so that the user config overrides the module instead of the other way around wrt. umask. Something like

``` nix
fullSettings = { 
  umask = 2; download-dir = downloadDir; incomplete-dir = incompleteDir;
} // cfg.settings
```

What do you think? This would mean that people who don't care to set the umask get the old behavior (transmission defaults to 18 aka 022 in octal, and so your change would mean a change in the NixOS defaults).
