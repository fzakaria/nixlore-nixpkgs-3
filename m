From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Sun, 29 Mar 2020 16:49:39 +0000
Message-ID: <82379.c605665546@nixpkgs.nixlore.dev>
In-Reply-To: <82379@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379#issuecomment-605665546
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Though in this case I'd still like to remove the previous `configFile` option, because it won't have the same meaning as after this change: Previously part of the settings were passed in via command line arguments, meaning you wouldn't have to specify them in the config file. But after this change, all settings are passed via the config file. Meaning if you previously set `configFile`, you wouldn't pass the command line settings after this change.
