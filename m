From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to configure ZFS event daemon
Date: Tue, 22 Jan 2019 04:27:18 +0000
Message-ID: <54435.c456267313@nixpkgs.nixlore.dev>
In-Reply-To: <54435@nixpkgs.nixlore.dev>
References: <54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54435#issuecomment-456267313
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can maybe solve the "duplicate entry" error by using something like `environment.etc."zfs/zed.d/zed.rc".text = lib.mkOverride "...";`?
