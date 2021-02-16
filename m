From: "jas8522" <jas8522@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Tue, 16 Feb 2021 18:09:00 +0000
Message-ID: <30348.c780020883@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-780020883
X-GitHub-Login: jas8522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did your systemd version or dbus version change as a result of polkit dependencies? I thought polkit was just that javascript-driven auth API, it seems odd that its presence would resolve the issue as I understand it.

No, they had been previously updated at least a few days before. Granted the server hadn't been restarted, and still hasn't (though I had tried restarting logind and a systemd daemon reload, which did not fix it). I suppose it's plausible that the installation of polkit forced the restart of some other service that was contributing to the issue. If so, I wish I knew which one it was...
