From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: link to libclang.dylib at absolute path on darwin
Date: Wed, 17 May 2017 20:38:10 +0000
Message-ID: <25309.c302224582@nixpkgs.nixlore.dev>
In-Reply-To: <25309@nixpkgs.nixlore.dev>
References: <25309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25309#issuecomment-302224582
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: fixDarwinDylibNames doesn't seem to fix this because the problem is in linking the binaries incorrectly. It looks like rtags  is doing something weird with CMake changing rtags in weird ways. Either way this patch does fix rtags for me while fixDarwinDylibNames doesn't change anything.
