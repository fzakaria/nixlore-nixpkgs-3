From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions
Date: Sun, 03 May 2020 15:13:48 +0000
Message-ID: <73165.c623125078@nixpkgs.nixlore.dev>
In-Reply-To: <73165@nixpkgs.nixlore.dev>
References: <73165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73165#issuecomment-623125078
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheSirC. I see three possible ways. Only the third one being correct, imho.
* Somehow fix the permissions inside /nix/store. I guess it may be hard because AFAIK they're reset to 444 on last installation stage
* Implement some weird hook using LD_PRELOAD or something like that. We should detect copy being created and fix permissions on the fly.
* Solve the problem upstream, I would say it's perfectly ok to have master-copy of files read-only. If not, why to copy them in the first place? It's responsibility of Factorio to ensure paths it's going to write to have appropriate permissions.
