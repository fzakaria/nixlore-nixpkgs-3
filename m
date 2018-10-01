From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Prometheus: upgrade configuration module to use the 2.x package
Date: Mon, 01 Oct 2018 19:40:36 +0000
Message-ID: <46069.c426036482@nixpkgs.nixlore.dev>
In-Reply-To: <46069@nixpkgs.nixlore.dev>
References: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069#issuecomment-426036482
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what @vcunat mean it to just make it depend on `system.stateVersion` which prometheus version to use. So basically for `system.stateVersion >= 18.09` it would be prometheus 2 for earlier ones it would be 1.

I actually also thought about making it depend on `system.stateVersion`, but I think creating a `prometheus2` module is probably the better way. Especially because it would support the recommended "migration strategy" of keeping prometheus running  in parallel.
