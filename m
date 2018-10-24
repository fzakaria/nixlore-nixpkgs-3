From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rngd: Fails to start with "can't open any entropy source"
Date: Wed, 24 Oct 2018 22:35:52 +0000
Message-ID: <31648.c432851772@nixpkgs.nixlore.dev>
In-Reply-To: <31648@nixpkgs.nixlore.dev>
References: <31648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31648#issuecomment-432851772
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `rngd` fails to start entirely then you are in a context where _no_ **hardware** source of entropy is available. Like VMs or containers.
You may disable it (`security.rngd.enable = false`) and use `haveged` instead (`services.haveged.enable = true`)

If `rngd` just logs _Unable to open file: /dev/tpm0_ at startup but remains active then you just don't have a TPM module in your system and rngd is using another hardware entropy source such as DRNG (aka Intel RDRAND). I can reproduce this situation in a VBox VM for example.

More on this topic:
https://www.certdepot.net/rhel7-get-started-random-number-generator/
