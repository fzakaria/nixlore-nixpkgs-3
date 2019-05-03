From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: support brightness control keys
Date: Fri, 03 May 2019 10:42:30 +0000
Message-ID: <60804.c489055571@nixpkgs.nixlore.dev>
In-Reply-To: <60804@nixpkgs.nixlore.dev>
References: <60804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804#issuecomment-489055571
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this configuration should perhaps be moved elsewhere because it's independent of `light` program because:

- `light` app doesn't need to be in system packages for this configuration to work.
- `actkbd` runs as root(?) so the udev rule isn't needed (if I understand correctly).

So, perhaps move this configuration option outside `programs.light` because it's totally orthogonal? What would be a good place?
