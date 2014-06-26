From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-journal-gatewayd crashes
Date: Thu, 26 Jun 2014 13:44:49 +0000
Message-ID: <3095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3095
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once I open the journal through https://localhost:6060 (it's nginx with ssl that proxies to the journal gateway with htpasswd access), I see some web interface but it has no data (combo boxes, ecc. yes, but no log files, all the info is zero). Then I see the following crash in the journal:

```
Jun 26 15:41:23 localhost systemd-journal-gatewayd[14628]: *** Error in `/nix/store/8cy1h04vqmh6nv34ki6z9sy2xvk5ky5d-systemd-212/lib/systemd/systemd-journal-gatewayd': double free or corruption (fasttop): 0x00007f84e4000e20 ***
```

This is the nginx proxy pass:

```
    server {
      listen 0.0.0.0:6060 ssl;
      server_name ${hostname};
      ssl_certificate ${certPath};
      ssl_certificate_key ${keyPath};

      auth_basic "Restricted";
      auth_basic_user_file ${htpasswdFile};

      location / {
        proxy_pass http://127.0.0.1:19531;
        proxy_set_header        Accept-Encoding   "";
        proxy_set_header        Host            $host;
        proxy_set_header        X-Real-IP       $remote_addr;
        proxy_set_header        X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header        X-Forwarded-Proto $scheme;
        proxy_redirect     off;
        add_header              Front-End-Https   on;
      }
    }
```

Also worth noting I'm using FSS with the journal.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3095
