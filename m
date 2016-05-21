From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers: fix broken module invocation
Date: Sat, 21 May 2016 21:28:47 +0000
Message-ID: <14598.c220801273@nixpkgs.nixlore.dev>
In-Reply-To: <14598@nixpkgs.nixlore.dev>
References: <14598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14598#issuecomment-220801273
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I haven't known about your work, sorry. I, too, moved INI attributes to `passthru` and removed several broken drivers. However, not all drivers do work now -- I think I haven't managed to build MySQL nor MariaDB drivers. What additional changes have you done? I'm willing to help rebasing your improvements atop current master.

EDIT: I have also removed additional tweaks from INI files. My reasoning has been that tweaks should be specified case-by-case and we should stick to defaults. However, if those tweaks are actually considered _de facto_ defaults we can return them -- I'm not knowledgeable enough about ODBC.
