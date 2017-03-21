From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Tue, 21 Mar 2017 16:07:51 +0000
Message-ID: <18825.c288128971@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-288128971
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, apparently `systemd-run -M` *does* return exit statuses: https://github.com/systemd/systemd/commit/7f129a1f7c934123061aa26029cff1784805f878

...unfortunately its output goes to the journal which is not very helpful for our use case.
