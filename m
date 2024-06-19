From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Wed, 19 Jun 2024 12:51:50 +0000
Message-ID: <76671.c2178645974@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-2178645974
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro on 23.11. `boot.supportedFilesystems = [ "nfs" ];` is sufficent for a fix: it starts the required service.

What would be required for this issue to be closed? Is there a logical place to document this requirement? The manual lacks a file share chapter.

----

Tangential: not required for GNOME. If you get a `Permission denied: Perhaps this host is disallowed or a privileged port is needed`, ensure you allow non-root mounts on the server-side.
