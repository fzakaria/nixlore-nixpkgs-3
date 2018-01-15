From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'mail' from mailutils hardcodes /usr/sbin/sendmail
Date: Mon, 15 Jan 2018 00:15:45 +0000
Message-ID: <21008.c357555179@nixpkgs.nixlore.dev>
In-Reply-To: <21008@nixpkgs.nixlore.dev>
References: <21008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21008#issuecomment-357555179
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that manually applying the changes introduced in #3619 works around the `Cannot open mailer` problem.

Having `postfix` configured locally I then ran into a problem of `/var/spool/mail/user` being a file instead of a folder (mbox vs maildir format?) leading to failed deliveries.
Removing the location manually and re-sending a message to this user allowed `postfix` to recreate the location in the correct format, solving the issue.
