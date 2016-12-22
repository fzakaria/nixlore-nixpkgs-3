From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ssh.forwardX11` vs `services.openssh.forwardX11`
Date: Thu, 22 Dec 2016 06:45:01 +0000
Message-ID: <21332.c268730694@nixpkgs.nixlore.dev>
In-Reply-To: <21332@nixpkgs.nixlore.dev>
References: <21332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21332#issuecomment-268730694
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're supposed to enable `services.openssh.fowardX11`, which in turn should automatically enable `programs.ssh.setXAuthLocation`.

https://github.com/NixOS/nixpkgs/commit/d69dce080daf2c7004a79950e73dba6545b9097e
"The intent is that programs.ssh.setXAuthLocation should be
automatically enabled if needed or if xauth is already available."
