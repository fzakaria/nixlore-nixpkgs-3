From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add a wrapper to gdb which adds gcc (or other paths) as safe path
Date: Sat, 28 Nov 2015 01:58:06 +0000
Message-ID: <11139.c160237914@nixpkgs.nixlore.dev>
In-Reply-To: <11139@nixpkgs.nixlore.dev>
References: <11139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11139#issuecomment-160237914
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, travis seems only to fail because 'no space left on device'. Not sure why it rebuilds so much, maybe a lot of qt/kde depends on gdb.
So, this works for me now, but thinking a little more about it I think it would be better to add some hook that adds all (or some?) packages of the current build environment to the safe gdb path. The problem is that, afaik gdb doesn't read any environment variables to add safe paths. So we have to add a "-x initscript" flag to the gdb call which this wrapper does, but I don't see how we can do this depending on hooks. An alternative might be to patch gdb to include an init script that reads the safe paths from some environment variable and then just change them in the hook. I'm also not sure how this works in the "nix-env -iA gdb"/environment.systemPackages=[gdb] case.
I'm also not completely sure of the security implications of adding all buildInputs to the safe paths, but I think you trust your buildInputs anyway.
Any comments?
