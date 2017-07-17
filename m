From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: mysqlBackup / postgresqlBackup filename patterns
Date: Mon, 17 Jul 2017 10:34:44 +0000
Message-ID: <27267.c315720165@nixpkgs.nixlore.dev>
In-Reply-To: <27267@nixpkgs.nixlore.dev>
References: <27267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27267#issuecomment-315720165
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleting the last X backups is possible, however care must be taken that only backups of the respective module are removed by the script in this directory.
Also for KISS reasons: if `pattern = "$(date +%e)"` a history of one month will be kept without any need for deletion.
