From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changing part of a declarative container restarts the whole container
Date: Thu, 16 Sep 2021 20:49:10 +0000
Message-ID: <82217.c921234647@nixpkgs.nixlore.dev>
In-Reply-To: <82217@nixpkgs.nixlore.dev>
References: <82217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82217#issuecomment-921234647
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does :) I have a prototype where `switch-to-configuration.pl` actually checks what has changed in a nspawn-unit and decides whether a reload (i.e. a `switch-to-configuration` inside the container) is sufficient or a reboot is necessary (e.g. if bind-mounts have changed).
