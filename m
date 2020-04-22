From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alertmanager behaviour changed on upgrade from 19.09 -> 20.03
Date: Wed, 22 Apr 2020 08:12:51 +0000
Message-ID: <85660.c617624351@nixpkgs.nixlore.dev>
In-Reply-To: <85660@nixpkgs.nixlore.dev>
References: <85660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85660#issuecomment-617624351
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I made some progress. I did look at the browser console and network requests, but didn't immediately spot anything. Now I noticed that if I access alertmanager via ssh port forwarding ( ssh -L 8080:localhost:9093 ...@alertmanager-nixos ) it works. So the problem is related to the reverse proxy. And I compared the console outputs. It seems that only through the reverse proxy and using HTTPS do I get this error:

    SecurityError: The operation is insecure. (script.js:1)

script.js is of course minified.

And this issue only occurs on Firefox, not chromium.

And this also doesn't fix the issue with grafana. But it seems that alertmanager isn't necessarily at fault
