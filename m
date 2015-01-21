From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GCE updates to ntp server and to fetch all ssh keys
Date: Wed, 21 Jan 2015 22:20:34 +0000
Message-ID: <5515.c70933662@nixpkgs.nixlore.dev>
In-Reply-To: <5515@nixpkgs.nixlore.dev>
References: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515#issuecomment-70933662
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oconnorr Indeed interesting use case, but that depends on if the host key name changes for the clone or not. On AWS, a different key means a different name, not sure about GCE. On AWS, the host key is also defined and copied from the private REST API at boot time so the problem doesn't pose itself (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/ec2-data.nix#L43-L69).
