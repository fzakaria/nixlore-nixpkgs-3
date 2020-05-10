From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Sun, 10 May 2020 21:26:55 +0000
Message-ID: <83474.c626392286@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-626392286
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note: it turns out that `DynamicUser=true` silently overrides the `TemporaryFileSystem=/:ro` and makes some of the filesystem sandboxing inert. Very frustrating behaviour on systemd's part, but I'm working to address it and also use stricter confinement.
