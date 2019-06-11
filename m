From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Tue, 11 Jun 2019 09:03:35 +0000
Message-ID: <62933.c500754254@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500754254
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem isn't the reference to `libMesaOpenCL.so` - that works fine.  The problem is that `libMesaOpenCL.so` then contains a hard-coded string referencing `mesa/lib/gallium-pipe`, but this file is in our case in `mesa-drivers/lib/gallium-pipe`.  I'm poking around the Mesa build system to see whether this can be changed.
