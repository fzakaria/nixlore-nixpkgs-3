From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On `environment.systemVariables`
Date: Sun, 08 May 2016 10:00:06 +0000
Message-ID: <2953.c217707068@nixpkgs.nixlore.dev>
In-Reply-To: <2953@nixpkgs.nixlore.dev>
References: <2953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2953#issuecomment-217707068
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I need `pam_env` in more than just `sudo`'s pam module, because as far as I can tell it is the only way to sanely set environment variables _before_ a login shell is started, which is important if you have a shell that depends on one or more variables.
