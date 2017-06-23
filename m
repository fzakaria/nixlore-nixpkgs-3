From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSHD doesn't work.
Date: Fri, 23 Jun 2017 10:15:02 +0000
Message-ID: <26776.c310628645@nixpkgs.nixlore.dev>
In-Reply-To: <26776@nixpkgs.nixlore.dev>
References: <26776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26776#issuecomment-310628645
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig , thank you.
`systemd.services.sshd.wantedBy = lib.mkOverride 40 [ "multi-user.target" ];` work very well without any problems.
