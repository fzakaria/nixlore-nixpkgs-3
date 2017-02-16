From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iputils: 20151218 -> 20161105
Date: Thu, 16 Feb 2017 10:20:14 +0000
Message-ID: <22822.c280291364@nixpkgs.nixlore.dev>
In-Reply-To: <22822@nixpkgs.nixlore.dev>
References: <22822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22822#issuecomment-280291364
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I thought about that, but this might be a bad idea as the flags are different. Commands might check for the existence of ping6/tracepath6 but break because of incompatible syntax. I would rather want to see `command not found`  in which case the programs can be patched rather then subtle bugs.
Also when do we want to get rid of these symlinks? There would be no deprecation message.
