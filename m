From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airsonic: fix virtualHost option
Date: Sun, 16 Feb 2020 23:16:21 +0000
Message-ID: <78129.c586766635@nixpkgs.nixlore.dev>
In-Reply-To: <78129@nixpkgs.nixlore.dev>
References: <78129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78129#issuecomment-586766635
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse Sorry, took a while until I found some time to try this. Unfortunately setting recommendedProxySettings breaks when there are other virtual hosts configured on the same machine and renders airsonic completely inaccessible.

It seems all right to use their settings, though I wonder what's going on here: what if other services are affected as well?
A diff between ours `recommendedProxySettings` and airsonic recommendation shows that:

1. we set an extra `Accept-Encoding ""`, probably unrelated
2. they set `proxy_max_temp_file_size 0`, probably unrelated
3. we set an extra `X-Forwarded-Server $host`, not sure but probably harmless
4. finally, we disagree on the value of `X-Forwarded-Host`: we use `$host` while they use `$http_host`.

The nginx docs says the following about `$host`

> in this order of precedence: host name from the request line, or host name from the “Host” request header field, or the server name matching a request

On the other hand `$http_host`:
> The value of the HTTP request header HOST when converted to lowercase and with 'dashes' converted to 'underscores'

The two could be different and thus break the connection if

- The server is not on port 80 or 443, or
- The virtual host has several names
