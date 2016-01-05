From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Tue, 05 Jan 2016 19:33:40 +0000
Message-ID: <11740.c169105941@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169105941
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @heydojo for the explanation. Some of that was already clear to me, but I think what I am still having trouble understanding is why any application, `glxinfo` or not, would need to be patched based on what driver is installed. It may end up to be the correct solution to simply patch it, but how would we know that `glxinfo` is the only app not seeing the correct library paths?

I have at least one other app not working correctly when I use unfree Catalyst, so I'm concerned this is a systemic problem.

Shouldn't every app, including `glxinfo`, be using whatever is in `/run/opengl-driver` as the driver?
