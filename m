From: "narobin" <narobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sat, 19 Dec 2026 08:36:51 +0000
Message-ID: <552103.c7863990042@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7863990042
X-GitHub-Login: narobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work on this PR! One small issue I ran into when setting up my instance with the provision module:
If you forget to specify `services.stalwart.provision.urls` it fails silently and stalls the build indefinitely. The same thing seems to happen if there's no server at the port specified.

Might be worth adding an assertion to check that at least one url is specified and a max retries or timeout for the script.
