From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NAnt
Date: Sat, 30 Jan 2016 06:30:20 +0000
Message-ID: <12682.c177087235@nixpkgs.nixlore.dev>
In-Reply-To: <12682@nixpkgs.nixlore.dev>
References: <12682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12682#issuecomment-177087235
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be built against `mono-2.0`, `mono-3.5` and `mono-4.0`, but each of them throws the same error. The other framework's versions do not supported.

I would sed all the files to substitute for example `4.0` to `4.5`, but it looks like some binary files are also specify their supported versions.
And of course I already tried a "dirty" solution with symlinking `mono/*/resgen.exe` to `4.5/resgen.exe`. That didn't succeed too.
