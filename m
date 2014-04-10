From: "dgroenewegen" <dgroenewegen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: httpd tomcat-connector extraWorkersProperties ignored
Date: Thu, 10 Apr 2014 20:06:17 +0000
Message-ID: <2202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2202
X-GitHub-Login: dgroenewegen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the extraWorkersProperties no longer show up in the generated workers.properties file

```
services.httpd = rec {
  ...
  extraSubservices = [
    { serviceType = "tomcat-connector";
      ...
      extraWorkersProperties = ''
        worker.list=loadbalancer
        ...
      '';
    }
  ];
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2202
