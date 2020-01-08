From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updates to awscli, botocore, boto3
Date: Wed, 08 Jan 2020 13:37:59 +0000
Message-ID: <77254.c572055513@nixpkgs.nixlore.dev>
In-Reply-To: <77254@nixpkgs.nixlore.dev>
References: <77254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77254#issuecomment-572055513
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid using `nix-shell`, it runs the setup hooks, sets up `PYTHONPATH`, and if you happen to have multiple Python applications, the paths will mingle. `nix run` should solve your issue then.
