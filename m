From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: ldap and libidn support as `curlFull`
Date: Sun, 26 Apr 2015 04:04:24 +0000
Message-ID: <7577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7577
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
building path(s) ‘/nix/store/3myngzra088pf24wlnjhkh9032lkc50a-user-environment’
created 1943 symlinks in user environment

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
Date: Sun, 26 Apr 2015 03:59:59 GMT
Etag: "359670651"
Expires: Sun, 03 May 2015 03:59:59 GMT
Last-Modified: Fri, 09 Aug 2013 23:54:35 GMT
Server: ECS (cpm/F845)
X-Cache: HIT
x-ec-custom-error: 1
Content-Length: 1270

```

Comments or suggestions are welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7577
base-commit: 5dd8538812c0b579b5c61192ff69512dc85d7b72
