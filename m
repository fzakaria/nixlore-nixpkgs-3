From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 14:16:35 +0000
Message-ID: <84608.c610413046@nixpkgs.nixlore.dev>
In-Reply-To: <84608@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#issuecomment-610413046
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other remark. I remember that when touch `systemd.nspawn.<>` options it wouldn't trigger a restart or reload of the service in the past. Is that's something we want to have? Using `systemd.services.<name>.restartTriggers = environment.etc."systemd/nspawn".source` ?

One problem with that I see now is that change of one nspawn container will trigger restart of other nspawn container.
Perhaps we want each nspawn file to be each own derivation to support this proper
