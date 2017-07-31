From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapper: DBus.Error.ServiceUnknown
Date: Mon, 31 Jul 2017 06:32:55 +0000
Message-ID: <27787.c318980495@nixpkgs.nixlore.dev>
In-Reply-To: <27787@nixpkgs.nixlore.dev>
References: <27787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27787#issuecomment-318980495
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need the NixOS integration, otherwise snapper service is not started.
If you want to try snapper in NixOS, import the _nixos/.../snapper.nix_ from master and configure it as described in that module. 
Keep in mind, every subvolume needs an additional subvolume called _.snapshots_ and the builtin configuration modifications command like create-config are not needed nor possible (immutable configs).
