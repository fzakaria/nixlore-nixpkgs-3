From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Tue, 06 Aug 2019 16:04:10 +0000
Message-ID: <66187.c518735258@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-518735258
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excuse me for replacing the label, I was focused on the statement that xlock is not in your environment and overlooked the actual issue.

> **Actual behavior**
> The screen goes black but doesn't lock after `services.xserver.xautolock.time`, presumably because of this:

As stated before it is normal that `xlock` is not available in your environment even though `xautolock` is enabled, but this looks like an issue with xlock itself. Could you provide some log output to debug the cause of the failing `xlock`? 
The log should be available via `journalctl --user -eu xautolock.service`.
