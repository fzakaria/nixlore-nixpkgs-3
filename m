From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: get-version-suffix script returns bad version given current tag structure
Date: Fri, 31 Aug 2018 02:23:12 +0000
Message-ID: <27226.c417529988@nixpkgs.nixlore.dev>
In-Reply-To: <27226@nixpkgs.nixlore.dev>
References: <27226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27226#issuecomment-417529988
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't get what the issue is. It may be me missing something obvious!!!
```
~ $ nixos-version
18.09.git.2428f5d (Jellyfish)
```
This is, AFAIK, used in [`nixos-rebuild`](https://github.com/NixOS/nixpkgs/blob/16b3217148b02ad5a2149b500dbfcfa08d7b46d7/nixos/modules/installer/tools/nixos-rebuild.sh#L314-L323), and works properly. Maybe I'm overlooking something silly?

Looking a bit deeper:
```
~/tmp/nixpkgs/nixpkgs 127 $ bash nixos/modules/installer/tools/get-version-suffix
.git.d72c3e8bb64
```
And this leaves me a bit more confused? This really only deals with the suffix?
