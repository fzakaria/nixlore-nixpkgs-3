From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kibana still failing with Elasticsearch - cherry pick request
Date: Thu, 20 Oct 2016 21:22:26 +0000
Message-ID: <19739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19739
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Refers to #19012 .  Kibana is broken at runtime "_This version of Kibana requires Elasticsearch ^2.4.0 on all nodes. I found the following incompatible nodes in your cluster: Elasticsearch v2.3.4 @ 127.0.0.1:9200 (127.0.0.1)_" 

This bug is fixed on "master" but is not backported in "release-16.09". 
### Steps to reproduce
1. in `configuration.nix` -> 

```
services.elasticsearch = {
    enable = true;
    port = 9200;
    listenAddress = "127.0.0.1";
};

services.kibana = {
    enable = true;
    elasticsearch.url = "http://127.0.0.1:9200";
    port = 8000;
}; 
```
1. with a browser (http://localhost:8000)[http://localhost:8000]
## Technical details
- System: NixOS: 16.09.773.b8ede35 (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 16.09.773.b8ede35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19739
