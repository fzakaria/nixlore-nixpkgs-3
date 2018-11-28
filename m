From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-shell: 8.3.3->8.4.1, fix hardcoded paths
Date: Wed, 28 Nov 2018 21:10:19 +0000
Message-ID: <49385.c442605728@nixpkgs.nixlore.dev>
In-Reply-To: <49385@nixpkgs.nixlore.dev>
References: <49385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49385#issuecomment-442605728
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I have to admit I wasn't aware of the `rake` task. It's a recent addition to the module, it seems @WilliButz and I were solving the same problem. Not backporting 658c865 sounds sensible. I've looked through the relevant gitlab rake code, and it seems to fork() into gitlab-shell to regenerate the keys, so with this patch everyone should get `/run/current-system/` on restart.
