From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: restore bridge slaves
Date: Tue, 04 Jul 2017 12:42:40 +0000
Message-ID: <26765.c312868314@nixpkgs.nixlore.dev>
In-Reply-To: <26765@nixpkgs.nixlore.dev>
References: <26765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26765#issuecomment-312868314
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The case where this is relevant and cannot be fixed with dependency definitions, is where interfaces are dynamically added. This happens e.g. when using KVM/libvirt and using the bridge for the VMs, we have this problem a lot and this would fix it. I cannot see a way to define any dependencies in order to fix this or any other solution currently.
