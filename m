From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix enableNumpy option
Date: Sat, 29 Feb 2020 00:54:54 +0000
Message-ID: <81313.c592796863@nixpkgs.nixlore.dev>
In-Reply-To: <81313@nixpkgs.nixlore.dev>
References: <81313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81313#issuecomment-592796863
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not familiar with how blender calls python. But another option would be to use `python.withPackages(ps: [ ps.numpy]);` as your "python" interpreter. Essentially this will symlinkjoin all the site packages together, so call that "python" would be as if you were calling one with numpy installed
