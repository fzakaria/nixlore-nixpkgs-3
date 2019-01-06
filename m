From: "kenogo" <kenogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New jupyter service
Date: Sun, 06 Jan 2019 21:43:35 +0000
Message-ID: <45697.c451777667@nixpkgs.nixlore.dev>
In-Reply-To: <45697@nixpkgs.nixlore.dev>
References: <45697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45697#issuecomment-451777667
X-GitHub-Login: kenogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm definitely interested in how to get python3 to work! Even when removing the logo options, the notebook still isn't able to connect to the kernel. I'm not sure what the `-f {connection_file}` is supposed to do either. Python doesn't even seem to have a `-f` flag

Edit: Nevermind, it works on localhost so it has got to be something with my nginx config. I'll write back when I figured it out.

2nd Edit: Fixed it, it must have had something to do with supporting Websocket. I just added the lines of nginx configuration from [here](http://www.albertauyeung.com/post/setup-jupyter-nginx-supervisor/)
