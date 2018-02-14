From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx HTTP/2 http2_max_requests = 1000 default results in downloads breaking
Date: Wed, 14 Feb 2018 17:34:02 +0000
Message-ID: <34970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34970
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

HTTP/2 is enabled by default on nginx on NixOS (though there [is now a setting](https://github.com/NixOS/nixpkgs/pull/32858) to disable it).

I ([re](https://bugzilla.mozilla.org/show_bug.cgi?id=1050329#c14)-)discovered that there is an issue with nginx's default setting of `http2_max_requests = 1000`, which results in every 1000th HTTP/2 over the same connection failing. There are multiple browser issues for this (e.g. [[1]](https://bugs.chromium.org/p/chromium/issues/detail?id=796199), [[2]](https://bugs.chromium.org/p/chromium/issues/detail?id=809683)).

I wrote up the problem with nginx here: https://trac.nginx.org/nginx/ticket/1250#comment:4

A workaround is to set `http2_max_requests` very high, e.g. to `100000000`.

I'd like to discuss whether we should add this workaround to the NixOS service, as it enables HTTP/2 by default.

CC @fpletz @globin @fadenb @domenkozar; please add others who might be interested in this.

### Steps to reproduce

Make a website with a few thousand small images on it, serve it via nginx on NixOS. You'll see an error in the Console and Network tab.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34970
