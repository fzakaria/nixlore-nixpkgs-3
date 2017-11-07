From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_cassandra_fails_with_=E2=80=9CInvalid_yaml.=E2=80=9D_in_sta?= =?utf-8?q?ndard_configuration?=
Date: Tue, 07 Nov 2017 12:44:54 +0000
Message-ID: <31349.c342471380@nixpkgs.nixlore.dev>
In-Reply-To: <31349@nixpkgs.nixlore.dev>
References: <31349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31349#issuecomment-342471380
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import from derivation is when in Nix you `import` something that has to be built first. That is undesirable, because it requires build steps before knowing the entire build plan. On hydra it is particularly bad, because when the derivation that is being imported fails, evaluation fails, and hydra will build it on the master node.
