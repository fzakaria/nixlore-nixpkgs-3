From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: missing parentheses
Date: Thu, 22 Dec 2016 15:35:14 +0000
Message-ID: <21324.c268824248@nixpkgs.nixlore.dev>
In-Reply-To: <21324@nixpkgs.nixlore.dev>
References: <21324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21324#issuecomment-268824248
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The indents are a non-issue here, if I understand what you meant. `or` is just associative as one would expect. It should work perfectly well to have
```nix
args.platform
or config.platform
or ((import ./platforms.nix).selectPlatformBySystem system)
```

The problem addressed by this PR was that `or` has a higher priority than a function call, so you do need the (outer) parentheses on the last line above.
