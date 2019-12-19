From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container network interfaces dependency loop
Date: Thu, 19 Dec 2019 18:31:24 +0000
Message-ID: <75951.c567608294@nixpkgs.nixlore.dev>
In-Reply-To: <75951@nixpkgs.nixlore.dev>
References: <75951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75951#issuecomment-567608294
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the systemd service is of `notify` type, which makes a lot of sense given the above; `; however, it is expected that the service sends a notification message via sd_notify(3) or an equivalent call when it has finished starting up.` - infinisil mentioned something suggesting that execstart would block the service forever unless something else is happening.
