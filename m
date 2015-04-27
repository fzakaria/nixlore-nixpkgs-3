From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Log Directory Substitution Not Complete
Date: Mon, 27 Apr 2015 02:58:00 +0000
Message-ID: <7584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7584
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error when trying to use the kafka scripts from the package:
  $ /nix/store/12ndbm9by7ccsb77lsx4kc9566pk4y6l-apache-kafka-2.10-0.8.2.1/bin/kafka-server-start.sh /nix/store/yh8hdd378j1gaaq73gk88ca7gzf590vg-apache-kafka-2.10-0.8.2.1/config/server.properties
  mkdir: cannot create directory ‘/nix/store/12ndbm9by7ccsb77lsx4kc9566pk4y6l-apache-kafka-2.10-0.8.2.1/bin/../logs’: Read-only file system
  log4j:ERROR setFile(null,true) call failed.
  java.io.FileNotFoundException: /nix/store/12ndbm9by7ccsb77lsx4kc9566pk4y6l-apache-kafka-2.10-0.8.2.1/bin/../logs/kafka-request.log (No such file or directory)
  at java.io.FileOutputStream.open(Native Method)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7584
