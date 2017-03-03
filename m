From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager service: support changing the mac-address
Date: Fri, 03 Mar 2017 22:27:05 +0000
Message-ID: <23464.c284087618@nixpkgs.nixlore.dev>
In-Reply-To: <23464@nixpkgs.nixlore.dev>
References: <23464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23464#issuecomment-284087618
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If changing the config affects the service definition, `restartIfChanged` suffices (on by default); otherwise you can add arbitrary derivations to `restartTriggers` (if you're generating a config file, for example, it'd make sense to add it to trigger a restart when the config changes).
