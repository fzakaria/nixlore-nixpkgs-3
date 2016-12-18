From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.8.7 -> 1.9.1
Date: Sun, 18 Dec 2016 15:42:51 +0000
Message-ID: <21173.c267828266@nixpkgs.nixlore.dev>
In-Reply-To: <21173@nixpkgs.nixlore.dev>
References: <21173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21173#issuecomment-267828266
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Anyway if you really want vagrant prepare your export automatically, you need to execute vagrant as root to add nfs export and reload export.

So, it wont cause trouble to nixos if you configure nfs as root to. To reload export `exportfs -ra`. But, the file own by nixos must be on /etc/exports.d and let end user manage other export files like /etc/exports and other files in /etc/export.d/
