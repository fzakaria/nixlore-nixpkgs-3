From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: PermissionsStartOnly should be false so pre/post scripts don't fail
Date: Sat, 29 Mar 2014 12:55:18 +0000
Message-ID: <2057.c38994819@nixpkgs.nixlore.dev>
In-Reply-To: <2057@nixpkgs.nixlore.dev>
References: <2057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2057#issuecomment-38994819
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well your change runs preStart script as postgresql user and this is not ok, because postgresql can't create dataDir(if it was not already created, which in your use case it alreaady was), so it fails in these cases.
