From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx module: listen directive
Date: Tue, 07 Aug 2018 15:45:49 +0000
Message-ID: <44623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44623
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want `listen 443;` to end up in the generated string of the virtualhosts sections. However, the module *mandates* an "addr" being specified. As such the module does not expose enough functionality. 

Relevant code:
```
        listenString = { addr, port, ssl, ... }:
          "listen ${addr}:${toString port} "
          + optionalString ssl "ssl "
          + optionalString (ssl && vhost.http2) "http2 "
          + optionalString vhost.default "default_server "
          + ";";
```

## Versions
18.03 and `master`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44623
