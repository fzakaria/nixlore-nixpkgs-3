From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Fri, 18 Jun 2021 14:52:03 +0000
Message-ID: <84446.c864095103@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-864095103
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mohe2015 About the virtualHost attribute for nginx, I'm not sure this is a common pattern. Usually high level modules make use of low level modules and if you want to do some more configuration on the low level module you can do it directly using it's interface.

I would claim that changing things like enabling acme or ssl are pretty common.
**Another option I would be fine with would be to prepend "wordpress-" or "wordpress-nginx-" or so to the service name.**

> 
> For the PR I will have a look and comment there

I'm not sure if it would really break but I assume if:
you have a wordpress service:
a.example.org
And you want to move a.example.org to b.example.org and move another webservice to a.example.org (with nginx service name "a.example.org")
Then the service names would clash and this would probably break stuff.
The assumption is that you can't change the wordpress service name as then the directory would change. So either I think the nginx service name should be based on the actual current hostname or it would probably need a prefix.
