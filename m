From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: restart hourly with a timer instead of RuntimeMaxSec
Date: Sat, 19 Dec 2026 13:41:38 +0000
Message-ID: <569001.r6423974950@nixpkgs.nixlore.dev>
In-Reply-To: <569001@nixpkgs.nixlore.dev>
References: <569001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569001#pullrequestreview-6423974950
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Nishimara, did you get a chance to check whether the periodic restart is still needed?

We'd prefer not to add services.zapret.restartInterval only to remove it later, since removing an option is a breaking change (requiring [mkRemovedOptionModule](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#module-updates) and a release notes entry).
