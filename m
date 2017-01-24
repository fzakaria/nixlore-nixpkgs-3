From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Kafka module has awkward default configuration for brokerId
Date: Tue, 24 Jan 2017 17:01:25 +0000
Message-ID: <22100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22100
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The default configuration](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/apache-kafka.nix) makes `brokerId` default to 0, which means you can only run one node with the default and then it'll complain that the broker with that ID is already registered. -1 seems like a better default, since that tells Kafka to pick a broker ID automatically.

cc @ragnard @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22100
