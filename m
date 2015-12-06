From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Sun, 06 Dec 2015 19:08:31 +0000
Message-ID: <11480.c162337491@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162337491
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be related to https://github.com/systemd/systemd/issues/1507 as well. I am currently suffering from this bug. What it does is that it tries to unmount all mounted filesystems as soon as a user session is started. If you log in as root it will actually umount stuff, also systemds filesystems under `/run` (setuid wrappers for example). This leaves my computer in a semi broken state where many operations won't work. When trying to substitute user via `su` I get similiar error messages to yours.

Have a look at your journal after a fresh start and look for umounting errors. Currently I am running systemd version 228 without this problem.
