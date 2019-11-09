From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: update to 10.4.1, port test to python
Date: Sat, 09 Nov 2019 09:26:01 +0000
Message-ID: <73064.c552082318@nixpkgs.nixlore.dev>
In-Reply-To: <73064@nixpkgs.nixlore.dev>
References: <73064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73064#issuecomment-552082318
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hum, I did some more speluking, and I found that the version in NixOS master (10.4.0) is borked?

using this config:
```nix
{ ... }:
{
  services.jellyfin.enable = true;
  networking.firewall.enable = false;
}
```
And from the VM terminal:
```console
[root@machine:~]# curl -v localhost:8096
*   Trying ::1:8096...
* TCP_NODELAY set
* Connected to localhost (::1) port 8096 (#0)
> GET / HTTP/1.1
> Host: localhost:8096
> User-Agent: curl/7.66.0
> Accept: */*
>
* Mark bundle as not supporting multiuse
< HTTP/1.1 302 Found
< Date: Sat, 09 Nov 2019 09:24:05 GMT
< Server: Kestrel
< Content-Length: 0
< Location: //web/index.html
<
* Connection #0 to host localhost left intact
```
This redirects to `//web/index.html`, which is not good :-/
