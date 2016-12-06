From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.hideProcessInformation prevents systemctl reboot issued by a regular user from working
Date: Tue, 06 Dec 2016 16:16:02 +0000
Message-ID: <20948.c265193266@nixpkgs.nixlore.dev>
In-Reply-To: <20948@nixpkgs.nixlore.dev>
References: <20948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20948#issuecomment-265193266
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`logind` runs with `root` privileges. It *has* the information about all processes. It should not matter that a regular user that wants to reboot doesn’t have it all.
