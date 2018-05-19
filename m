From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thinkfan: use non-deprecated keywords in config file.
Date: Sat, 19 May 2018 18:17:50 +0000
Message-ID: <40768.c390423196@nixpkgs.nixlore.dev>
In-Reply-To: <40768@nixpkgs.nixlore.dev>
References: <40768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40768#issuecomment-390423196
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be nice if people wouldn't have to specify/configure this module at all. 

I also have `/sys/devices/virtual/hwmon/hwmon0/temp1_input` available, and it should be possible to let the service at boot figure out whether that file exists and if so, to use that as a default file location. In general, it should be possible for other people to also contribute to this with their configurations, such that at some point all of this just works *without* user configuration (because the module already does all the configuration).

Having said that, I do think this is an improvement on the status quo.
