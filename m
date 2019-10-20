From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud update: General error: 1 no such table: oc_appconfig
Date: Sun, 20 Oct 2019 12:45:24 +0000
Message-ID: <67323.c544249029@nixpkgs.nixlore.dev>
In-Reply-To: <67323@nixpkgs.nixlore.dev>
References: <67323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67323#issuecomment-544249029
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently updated my nextcloud instance from NixOS 19.03 with state version 18.09 to NixOS 19.09 with state version 19.09 and faced the same issue. I noticed `owncloud.db` was several MB in size whereas `nextcloud.db` was just a few KB. After deleting `nextcloud.db` and renaming `owncloud.db` to `nextcloud.db` I was able to run `systemctl start nextcloud-setup` which successfully upgraded my database and fixed the installation. I guess somewhere in between these versions they renamed the database file.
