From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam cannot connect to friends network
Date: Fri, 03 Aug 2018 08:36:46 +0000
Message-ID: <44254.c410185907@nixpkgs.nixlore.dev>
In-Reply-To: <44254@nixpkgs.nixlore.dev>
References: <44254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44254#issuecomment-410185907
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been experimenting with `nixos-rebuild build-vm` and discovered that the problem only occurs when I have this line in my configuration.nix:

    time.timeZone = "Australia/Sydney";

Temporary workaround: launch Steam as `TZ=UTC steam`.
