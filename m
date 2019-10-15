From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx-prometheus-exporter.service should depend on nginx.service
Date: Tue, 15 Oct 2019 14:13:14 +0000
Message-ID: <71187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71187
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The default configuration for services.prometheus.exporters.nginx generates a systemd service that does not depend on nginx to be up. However, the nginx prometheus exporter fails at startup if nginx is not running:

```
nginx-prometheus-exporter[21526]: 2019/10/15 11:56:04 Could not create Nginx Client: failed to get http://localhost/nginx_status: Get http://localhost/nginx_status: dial tcp [::1]:80: connect: connection refused
```

**To Reproduce**
Steps to reproduce the behavior:
1. systemctl restart nginx nginx-prometheus-exporter
2. Get unlucky with restart parallelism

**Expected behavior**
Proper dependencies are required.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nixos/modules/services/monitoring/prometheus/exporters.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71187
