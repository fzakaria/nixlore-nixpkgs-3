From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Thu, 20 Apr 2017 17:15:37 +0000
Message-ID: <23024.c295821528@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-295821528
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my bad, I only tested the build after that change but I forgot to actually run my test VM. You are right, the call to `patchPhase` is necessary and I reverted that change. I also disabled the `set_hostname`/`update_hostname` functionality by default, as this broke the cloudinit test in https://github.com/NixOS/nixpkgs/pull/23173 .
