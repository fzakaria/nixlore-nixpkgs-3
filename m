From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quasselcore doesn't work because qt5 libs don't have sqlite plugin enabled
Date: Sat, 02 Sep 2017 22:46:45 +0000
Message-ID: <28911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28911
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS unstable, the relevant configuration is just `services.quassel.enable = true`

here's the journalctl logs

```
Sep 02 15:40:16 thufir systemd[1]: Started Quassel IRC client daemon.                                                                                                                                                                         
Sep 02 15:40:16 thufir quasselcore[18374]: ()                                                                                                                                                                                                 
Sep 02 15:40:16 thufir quasselcore[18374]: Could not initialize any storage backend! Exiting...                                                                                                                                               
Sep 02 15:40:16 thufir quasselcore[18374]: Currently, Quassel supports SQLite3 and PostgreSQL. You need to build your                                                                                                                         
Sep 02 15:40:16 thufir quasselcore[18374]: Qt library with the sqlite or postgres plugin enabled in order for quasselcore                                                                                                                     
Sep 02 15:40:16 thufir quasselcore[18374]: to work.   
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28911
