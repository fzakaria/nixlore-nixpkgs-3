From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] matrix-synapse: 0.34.1.1 -> 0.99.0
Date: Wed, 06 Feb 2019 14:46:48 +0000
Message-ID: <55320.c461048844@nixpkgs.nixlore.dev>
In-Reply-To: <55320@nixpkgs.nixlore.dev>
References: <55320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55320#issuecomment-461048844
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to rewrote the test a bit because synapse will not generate self signed certificates anymore.
I did something similar to the etcd-cluster test where a CA and a rsa key are generated.

EDIT: the "removing the certificate generation from prestart" was a mistake, it is still generating useful keys
