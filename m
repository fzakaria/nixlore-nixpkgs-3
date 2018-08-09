From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx module: recommendedProxySettings has no rationale in source code
Date: Thu, 09 Aug 2018 12:57:06 +0000
Message-ID: <44816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44816
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Importance
Low

## Issue description

In particular `proxy_http_version      1.0;` might be controversial. (E.g.: why not 1.1 for modern systems?) 
I think every line should either reference nginx documentation or document why it's being used. 

```
  ${optionalString (cfg.recommendedProxySettings) ''
        proxy_redirect          off;
        proxy_connect_timeout   90;
        proxy_send_timeout      90;
        proxy_read_timeout      90;
        proxy_http_version      1.0;
        include ${recommendedProxyConfig};
      ''}
```

Applicable to `18.03` and `master` .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44816
