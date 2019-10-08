From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 08 Oct 2019 23:38:58 +0000
Message-ID: <65397.c539748954@nixpkgs.nixlore.dev>
In-Reply-To: <65397@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#issuecomment-539748954
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
* upgrade sympa package to 6.2.48
* use tmpfiles instead of `RuntimeDirectory` because `/run/sympa/wwsympa.sock` needs to be owned by `nginx`
* explicitly tell sympa to use `/run/mysqld/mysqld.sock` for connecting to mysql on localhost because 6.2.48 looks for it under /tmp for some reason
