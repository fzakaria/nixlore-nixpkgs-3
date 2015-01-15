From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Thu, 15 Jan 2015 20:56:55 +0000
Message-ID: <5542.c70160119@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-70160119
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update implements .instances as supported by pierron, me, Eelco. Now that I understood that there is a use case for mysql.systemPackage I dropped the idea of using the shorter services.mysqls.name version.

This also introduces resource tracking so that two mysql instances don't use same port or socket by accident.
