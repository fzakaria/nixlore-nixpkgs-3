From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/couchdb: fix stopping of service, by making it non-forking, a few other improvments
Date: Mon, 10 Mar 2014 12:23:46 +0000
Message-ID: <1911.c37176512@nixpkgs.nixlore.dev>
In-Reply-To: <1911@nixpkgs.nixlore.dev>
References: <1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37176512
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without forking, you need to switch to a different way to notify "I'm ready" to systemd.
Otherwise other units cannot easily depend on it, because couchdb will take some time to start up and have its socket ready. Specifying `depends` and `after` will no longer be enough.
See explaination here https://github.com/NixOS/nixos/pull/234
