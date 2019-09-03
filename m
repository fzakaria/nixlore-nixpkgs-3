From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] replace deprecated usage of PermissionsStartOnly (part 1)
Date: Tue, 03 Sep 2019 14:04:51 +0000
Message-ID: <59389.c527473439@nixpkgs.nixlore.dev>
In-Reply-To: <59389@nixpkgs.nixlore.dev>
References: <59389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59389#issuecomment-527473439
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth That is unfortunate. Sorry for the inconvenience. Given what you said I believe the fix should be to add an additional entry to `systemd.tmpfiles.rules`: `"Z '${cfg.dataDir}' 0700 zookeeper - - -"`.

If you would be willing to test that would be appreciated.
