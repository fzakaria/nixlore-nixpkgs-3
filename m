From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adr-tools: init at 3.0.0
Date: Thu, 02 Apr 2020 16:52:41 +0000
Message-ID: <57901.rc402462755@nixpkgs.nixlore.dev>
In-Reply-To: <57901.rc399838050@nixpkgs.nixlore.dev>
References: <57901@nixpkgs.nixlore.dev> <57901.rc399838050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57901#discussion_r402462755
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adr-tools/default.nix b/pkgs/tools/misc/adr-tools/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  patches = [ ./Makefile.patch ];
> +
> +  propagatedBuildInputs = [ getopt bashInteractive ];
> +
> +  buildPhase = ''
> +    patchShebangs src/

The tests fail without this buildPhase. They should though as the shebangs will still read `#!/bin/bash` afterwards. So it seems it is not done automatically.
