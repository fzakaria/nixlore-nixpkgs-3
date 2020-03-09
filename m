From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Mon, 09 Mar 2020 02:08:46 +0000
Message-ID: <82102.c596300097@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-596300097
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds `dependsOnService`.

It's the same as `dependsOn`, except it doesn't focus solely on other containers. It allows you to wait on any arbitrary service.

I use this for creating a one-shot `docker-pull.service` that pulls in the containers once and which gets used by many different services.
