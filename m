From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix no longer loads channel or cache
Date: Mon, 04 Jun 2018 16:28:21 +0000
Message-ID: <41312.c394416811@nixpkgs.nixlore.dev>
In-Reply-To: <41312@nixpkgs.nixlore.dev>
References: <41312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41312#issuecomment-394416811
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce the failure, but `nix-channel --update` indeed does not behave normally. Instead of
```
curl: Couldn't find host nixos.org in the .netrc file; using defaults
download thread waiting for 10000 ms
download thread waiting for 10000 ms
download thread waiting for 10000 ms
download thread waiting for 10000 ms
curl: Resolving timed out after 10010 milliseconds
```
from the log above I get
```
curl: Couldn't find host nixos.org in the .netrc file; using defaults
download thread waiting for 10000 ms
download thread waiting for 10000 ms
download thread waiting for 10000 ms
download thread waiting for 10000 ms
# <-- here it sleeps for 10 seconds
curl:   Trying 54.217.220.47...
# <-- now it continues normally
```
So I can debug this 10 second sleep.
