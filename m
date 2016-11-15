From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: Fixed typo preventing clamd service from starting
Date: Tue, 15 Nov 2016 01:07:40 +0000
Message-ID: <20304.c260515529@nixpkgs.nixlore.dev>
In-Reply-To: <20304@nixpkgs.nixlore.dev>
References: <20304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20304#issuecomment-260515529
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the underlying issue. The fixupPhase was overridden if a freshclam config was given. In the fixupPhase the binaries are moved from sbin to bin and the symlink sbin -> bin is created.
