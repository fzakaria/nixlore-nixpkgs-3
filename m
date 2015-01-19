From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot service doesn't start on reboot
Date: Mon, 19 Jan 2015 00:59:41 +0000
Message-ID: <5830.c70435338@nixpkgs.nixlore.dev>
In-Reply-To: <5830@nixpkgs.nixlore.dev>
References: <5830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5830#issuecomment-70435338
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that it has a dependency on network. This part is inconsistent among most of our services, we should write down a policy.

Rather than `always` I'd use `on-failure`. I'm still uncertain about the `RestartSec`, you can always override such stuff. Again we don't have any policy about this. Since it's overridable easily by the user I have not strong feeling. cc @viric @edolstra
