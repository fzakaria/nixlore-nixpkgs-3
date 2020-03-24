From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Tue, 24 Mar 2020 15:58:17 +0000
Message-ID: <49415.c603327442@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-603327442
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp: Individually setting `stopIfChanged = false` would not fix it because there are too many services we'd have to mark in this way

Something that would fix things for us would be to add a custom `X-RestartOnReconfiguration` option or something similar.  That way we could ensure that any reverse dependency which triggers restarts of other services could always be stopped and started alongside the upgraded services to avoid triggering a premature restart.
