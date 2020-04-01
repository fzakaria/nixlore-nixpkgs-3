From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: hardcode gsettings schemas
Date: Wed, 01 Apr 2020 05:42:06 +0000
Message-ID: <83245.c607045397@nixpkgs.nixlore.dev>
In-Reply-To: <83245@nixpkgs.nixlore.dev>
References: <83245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83245#issuecomment-607045397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved the schema initialization from initializer lists inside the constructor, where the auxiliary objects will be unref’d upon leaving the stack frame (thanks to the magic of `g_autoptr`). Not sure if fetching also https://github.com/FedoraQt/QGnomePlatform/commit/db2afbed7cdcc63b6d27341bd6920a84e5e00598 is worth it.
