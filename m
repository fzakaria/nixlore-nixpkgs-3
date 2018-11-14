From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresqlBackup: set to umask to 0077
Date: Wed, 14 Nov 2018 01:35:20 +0000
Message-ID: <49840.c438504761@nixpkgs.nixlore.dev>
In-Reply-To: <49840@nixpkgs.nixlore.dev>
References: <49840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49840#issuecomment-438504761
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa I realize my mistake:

UMask is being applied to both the preStart and the script code being executed. /var/backup doesn't exist so the UMask is being applied to that folder as root and hence unreadable by postgres in the script block of your code, hence the permission denied error.

I was incorrect about using the systemd UMask here and what you were doing was perfectly correct. Sorry for that.

Great patch, and given the security aspect this should definitely get back ported to 18.09 as well. Just need to find someone to merge now.
