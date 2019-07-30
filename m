From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: Add authentication support
Date: Tue, 30 Jul 2019 11:17:42 +0000
Message-ID: <36421.c516376247@nixpkgs.nixlore.dev>
In-Reply-To: <36421@nixpkgs.nixlore.dev>
References: <36421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421#issuecomment-516376247
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked if mongodb would support hashed passwords, but it seems it requires the cleartext password for account creation. So I agree, removing the ``initialRootPassword`` is the best way forward. If somebody really wants to create a hard-coded root account, they can abuse the ``initialScript``, but then they are clearly on their own.
