From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nat - can't access services on the NAT box host
Date: Sun, 29 Dec 2019 06:47:28 +0000
Message-ID: <76115.c569479855@nixpkgs.nixlore.dev>
In-Reply-To: <76115@nixpkgs.nixlore.dev>
References: <76115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76115#issuecomment-569479855
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. I'm pretty confused and I've looked at this on a few occasions. I'm not sure that I actually want anything related to forwardPorts. If I think of the analogue of a router with forwarded ports... that's not what I'm looking for.

In the picture below, the wireguard client can access the receiver server, but cannnot access the python server running on the wireguard/web server.

My expectation is that it should be accessible via 192.168.1.35:8000 (possibly also 192.168.2.1:8000 as well).

```
                  +--------------------------------------------------+
+-------------+   |  +--------------------------+  +----------------+|
| 192.168.2.2 |   |  |                          |  |                ||
| wg client   |   |  | wireguard/web server     |  | receiver       ||
+-------------+   |  | 192.168.1.35 (en....)    |  | 192.168.1.112  ||
        |         |  | 192.168.2.1/24 (wg0)     |  |                ||
        |------------------------------wg0- -----------> OK!        ||
                  |  |                          |  |                ||
                  |  | python3 -m http.server   |  +----------------+|
                  |  | (http://0.0.0.0:8000)    |                    |
                  |  +--------------------------+                    |
                  |           home network = 192.168.1.1/24          |
                  +--------------------------------------------------+
                                                                      
```
