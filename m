From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: service not restarted after config change
Date: Thu, 12 Jul 2018 13:03:29 +0000
Message-ID: <43341.c404504808@nixpkgs.nixlore.dev>
In-Reply-To: <43341@nixpkgs.nixlore.dev>
References: <43341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43341#issuecomment-404504808
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably due to ```services.openssh.startWhenNeeded```. When ssh is running in socket activated mode, the individually spawned instances are not restarted (and shouldn't be).
