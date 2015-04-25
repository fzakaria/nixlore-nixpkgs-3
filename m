From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] curl: ldap and libidn support as `curlFull`
Date: Sat, 25 Apr 2015 19:15:09 +0000
Message-ID: <7570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7570
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some of #7248.

Before:

```
% nix-env -f $HOME/packages/nixpkgs -iA curl
replacing old ‘curl-7.41.0’
installing ‘curl-7.41.0’

% curl -u : --negotiate -I https://example.com
curl: option --negotiate: the installed libcurl version doesn't support this
curl: try 'curl --help' for more information

```

After:

```
% nix-env -f $HOME/packages/nixpkgs -iA curlFull
replacing old ‘curl-7.41.0’
installing ‘curl-7.41.0’

% curl -u : --negotiate -I https://example.com
HTTP/1.1 200 OK
Accept-Ranges: bytes
Cache-Control: max-age=604800
Content-Type: text/html
Date: Sat, 25 Apr 2015 19:09:20 GMT
Etag: "359670651"
Expires: Sat, 02 May 2015 19:09:20 GMT
Last-Modified: Fri, 09 Aug 2013 23:54:35 GMT
Server: ECS (rhv/8199)
X-Cache: HIT
x-ec-custom-error: 1
Content-Length: 1270

```

Comments or suggestions are welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7570
base-commit: 173da15f75d43114743838707f18cd743993e017
