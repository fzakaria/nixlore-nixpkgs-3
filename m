From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: add openFirewall setting
Date: Mon, 12 Nov 2018 06:27:02 +0000
Message-ID: <50256.r173762690@nixpkgs.nixlore.dev>
In-Reply-To: <50256@nixpkgs.nixlore.dev>
References: <50256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50256#pullrequestreview-173762690
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There appear to be two schools regarding addition of settings like `openFirewall`.

Basically, the drawback such options have is that they slow down all evaluations, even if the module is never used. Ideally this wouldn't be the case and such options could be accepted without thinking twice about it, but… It may be a better idea to just document the required `allowedTCPPorts` in `services.nextcloud.enable`.
