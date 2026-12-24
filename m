From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.13.0 -> 0.13.1
Date: Thu, 24 Dec 2026 14:59:27 +0000
Message-ID: <606936.c8037079183@nixpkgs.nixlore.dev>
In-Reply-To: <606936@nixpkgs.nixlore.dev>
References: <606936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606936#issuecomment-8037079183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>> Problem: [low_keepalive_requests] keepalive_requests is below 1000, or keep-alive is disabled.
Description: The keepalive_requests directive should be at least 1000, and keepalive_timeout should not be 0. Lower values may result in client disconnections.
Additional info: https://gixy.io/plugins/low_keepalive_requests/
Reason: `keepalive_timeout 0` disables keep-alive: the connection is closed after every request (HTTP/1.x only: HTTP/2 and HTTP/3 use the server-level value).
Pseudo config:

server {
	server_name nextcloud;
	
	location ^~ /push/ {
		keepalive_timeout 0;
	}
}
```

in `nextcloud35.tests` @ma27
