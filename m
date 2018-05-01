From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Tue, 01 May 2018 14:50:56 +0000
Message-ID: <39386.c385689915@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-385689915
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread A potential thought is that ProtectSystem=full is causing problems because your boot directory is `/boot`.  See https://www.freedesktop.org/software/systemd/man/systemd.exec.html under `ProtectSystem`.  It's not clear  to me what happens if you put the same path under `ReadWritePaths` and enable `ProtectSystem`.  So you might need to just patch the systemd unit in your packaging.
