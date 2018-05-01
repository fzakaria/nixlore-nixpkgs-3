From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog 5: dd-agent.service misses gohai dependency
Date: Tue, 01 May 2018 13:04:50 +0000
Message-ID: <39810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39810
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
systemctl status dd-agent.service | grep -o 'dd.collector.*gohai.*'
dd.collector | checks.collector(collector.py:793) | gohai file not found
dd.collector[13874]: INFO (collector.py:793): gohai file not found
```

Expected output: empty

gohai can be found here: https://github.com/DataDog/gohai

This holds for nixpkgs master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39810
