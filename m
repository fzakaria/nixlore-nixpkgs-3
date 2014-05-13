From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix shell on containers, preserve session
Date: Tue, 13 May 2014 09:12:45 +0000
Message-ID: <2215.c42933163@nixpkgs.nixlore.dev>
In-Reply-To: <2215@nixpkgs.nixlore.dev>
References: <2215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2215#issuecomment-42933163
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker maybe you are using systemd-nspawn from your shell. Try instead to create a systemd service which uses systemd-nspawn. The reason is that systemd has audit capability for modifying loginuid, whereas your shell doesn't.
