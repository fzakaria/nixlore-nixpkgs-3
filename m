From: "wadells" <wadells@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question about kernel module configs and it not being found on Live CD
Date: Sun, 27 Dec 2015 03:06:35 +0000
Message-ID: <10912.c167376576@nixpkgs.nixlore.dev>
In-Reply-To: <10912@nixpkgs.nixlore.dev>
References: <10912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10912#issuecomment-167376576
X-GitHub-Login: wadells
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about the issue further, I don't even think we'd want to bother with `kernelExtraConfigs` for plaforms that don't have a `kernelAutoModules`.  We can keep the setting in common-config.nix, and just replace `IKCONFIG y` with `IKCONFIG m`, which will satisfy `IKCONFIG_PROC`s dependency.
