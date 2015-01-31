From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for Zoneminder
Date: Sat, 31 Jan 2015 22:34:29 +0000
Message-ID: <5005.c72340330@nixpkgs.nixlore.dev>
In-Reply-To: <5005@nixpkgs.nixlore.dev>
References: <5005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5005#issuecomment-72340330
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my tree:

https://github.com/bjornfor/nixpkgs/commits/zoneminder3

Status is that it's still not working properly. There is a webui that talks to the backend, and my web camera seems active (LED is on), but I cannot get live preview in the webui. (And probably other issues I haven't gotten to yet.)

From one of my commit messages (regarding missing live preview in the webui):

```
I get this in the log:

  lighttpd[21443]: (mod_fastcgi.c.2695) FastCGI-stderr: PHP message: ERR [socket_sendto( /tmp/zm/zms-500183s.sock ) failed: No such file or directory]

And according to this[1], it's because zms (CGI script) isn't running.

[1]: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=741738
```

At that point I thought to contact upstream for help, but I haven't gotten to it yet.

The tree I linked to above currently adds zoneminder as a lighttpd sub-service. To test it you must add `services.lighttpd = { enable = true; zoneminder.enable = true; }` to configuration.nix.
