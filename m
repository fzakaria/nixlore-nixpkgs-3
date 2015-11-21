From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sat, 21 Nov 2015 15:10:48 +0000
Message-ID: <11177.c158650467@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158650467
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be a dirty workaround might be the use of some proxy, like
```
url = http://www.my_proxy_site.com/nix_proxy.php?hash_algorithm=foo&hash_value=bar&network=tor&hint_url_1=<the first url to try>&hint_url_2=<the second URL to try>&<etc.>
```
and for local proxies the .nix file is preprocessed by replacing
```
www.my_proxy_site.com/
with
localhost:<some port number>/
```
Probing for different, mirroring, URL-s would then be the task of the proxy.
