From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Mon, 25 Sep 2017 18:24:58 +0000
Message-ID: <29703.c331969977@nixpkgs.nixlore.dev>
In-Reply-To: <29703@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#issuecomment-331969977
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @florianjacob, thanks for the comments.
1. I do not know why the `-u` option is required, but at least it won't harm anything.
2. If I understand correctly, the privileges granted to the backup user will be added to what they already have.
3. I have implemented your suggestion to use a different default user for backups.
4. I have included @fadenb's systemd timer change and made improvements to the error handling.
