From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Issue #7584 Kafka Log Directory Not Writeable
Date: Mon, 27 Apr 2015 03:00:18 +0000
Message-ID: <7585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7585
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix quotes in substitution so LOG_DIR is set to a writeable location.

Reproduced error from #7584 with this no error and verified log is written to location:
$ /nix/store/yh8hdd378j1gaaq73gk88ca7gzf590vg-apache-kafka-2.10-0.8.2.1/bin/kafka-server-start.sh /nix/store/yh8hdd378j1gaaq73gk88ca7gzf590vg-apache-kafka-2.10-0.8.2.1/config/server.properties  
[2015-04-26 19:56:25,370] INFO Verifying properties (kafka.utils.VerifiableProperties)
[2015-04-26 19:56:25,413] INFO Property broker.id is overridden to 0 (kafka.utils.VerifiableProperties)

$ ls /tmp/apache-kafka-logs
total 12  
238378449 0 controller.log     238353137 4 kafkaServer-gc.log  238378450 8 server.log
238378448 0 kafka-request.log  238378451 0 log-cleaner.log     238378452 0 state-change.log

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7585
base-commit: de808ae79fcdabe461ab220626b3a2dbd2e0b050
